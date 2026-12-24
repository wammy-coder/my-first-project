import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/firebase_push_service.dart';

class PaymentEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _uid(Session session) {
    final id = session.authenticated?.userIdentifier;
    if (id == null) {
      throw Exception('Authentication required.');
    }
    return id;
  }

  String _requiredPassword(Session session, String key) {
    final value = session.passwords[key];
    if (value == null || value.trim().isEmpty) {
      throw Exception(
        'Payment configuration missing: $key. '
        'Add it to config/passwords.yaml or SERVERPOD_PASSWORD_$key.',
      );
    }
    return value.trim();
  }

  Future<PaymentOrderResponse> createPaymentOrder(
    Session session,
    int bookingId,
  ) async {
    final uid = _uid(session);

    final booking = await Booking.db.findById(session, bookingId);

    if (booking == null || booking.userId != uid) {
      throw Exception('Booking not found.');
    }

    if (booking.status == 'Cancelled') {
      throw Exception('Cancelled booking cannot be paid.');
    }

    if (booking.paymentStatus == 'Paid') {
      throw Exception('Booking is already paid.');
    }

    if (booking.totalAmount <= 0) {
      throw Exception('Invalid booking amount.');
    }

    final keyId = _requiredPassword(session, 'razorpayKeyId');
    final keySecret = _requiredPassword(session, 'razorpayKeySecret');

    final amountPaise = (booking.totalAmount * 100).round();

    final existing = await PaymentTransaction.db.findFirstRow(
      session,
      where: (t) =>
          t.bookingId.equals(bookingId) &
          t.userId.equals(uid) &
          t.status.equals('Created'),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );

    if (existing != null) {
      return PaymentOrderResponse(
        keyId: keyId,
        orderId: existing.providerOrderId,
        amountPaise: existing.amountPaise,
        currency: existing.currency,
        bookingId: bookingId,
      );
    }

    final receipt = 'tourvia_booking_$bookingId';

    final response = await http.post(
      Uri.parse('https://api.razorpay.com/v1/orders'),
      headers: {
        'Authorization':
            'Basic ${base64Encode(utf8.encode('$keyId:$keySecret'))}',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'amount': amountPaise,
        'currency': 'INR',
        'receipt': receipt,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Razorpay order creation failed.');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final orderId = data['id'] as String?;

    if (orderId == null || orderId.isEmpty) {
      throw Exception('Razorpay returned an invalid order.');
    }

    final now = DateTime.now();

    await PaymentTransaction.db.insertRow(
      session,
      PaymentTransaction(
        userId: uid,
        bookingId: bookingId,
        provider: 'razorpay',
        providerOrderId: orderId,
        providerPaymentId: null,
        providerSignature: null,
        amountPaise: amountPaise,
        currency: 'INR',
        status: 'Created',
        createdAt: now,
        updatedAt: now,
      ),
    );

    return PaymentOrderResponse(
      keyId: keyId,
      orderId: orderId,
      amountPaise: amountPaise,
      currency: 'INR',
      bookingId: bookingId,
    );
  }

  Future<Booking> verifyPayment(
    Session session, {
    required int bookingId,
    required String razorpayOrderId,
    required String razorpayPaymentId,
    required String razorpaySignature,
  }) async {
    final uid = _uid(session);

    final transaction = await PaymentTransaction.db.findFirstRow(
      session,
      where: (t) =>
          t.bookingId.equals(bookingId) &
          t.userId.equals(uid) &
          t.providerOrderId.equals(razorpayOrderId),
    );

    if (transaction == null) {
      throw Exception('Payment transaction not found.');
    }

    final booking = await Booking.db.findById(session, bookingId);

    if (booking == null || booking.userId != uid) {
      throw Exception('Booking not found.');
    }

    final keySecret = _requiredPassword(session, 'razorpayKeySecret');

    final payload = '$razorpayOrderId|$razorpayPaymentId';

    final expectedSignature = Hmac(
      sha256,
      utf8.encode(keySecret),
    ).convert(utf8.encode(payload)).toString();

    if (!_constantTimeEquals(
      expectedSignature,
      razorpaySignature,
    )) {
      transaction.status = 'Failed';
      transaction.updatedAt = DateTime.now();

      await PaymentTransaction.db.updateRow(
        session,
        transaction,
      );

      throw Exception('Invalid payment signature.');
    }

    final paymentResponse = await http.get(
      Uri.parse(
        'https://api.razorpay.com/v1/payments/$razorpayPaymentId',
      ),
      headers: {
        'Authorization':
            'Basic ${base64Encode(utf8.encode('${_requiredPassword(session, 'razorpayKeyId')}:$keySecret'))}',
      },
    );

    if (paymentResponse.statusCode < 200 || paymentResponse.statusCode >= 300) {
      throw Exception('Unable to verify payment status with Razorpay.');
    }

    final payment = jsonDecode(paymentResponse.body) as Map<String, dynamic>;

    final returnedOrderId = payment['order_id'] as String?;
    final paymentStatus = payment['status'] as String?;
    final paymentAmount = payment['amount'];

    if (returnedOrderId != razorpayOrderId) {
      throw Exception('Payment order mismatch.');
    }

    if (paymentStatus != 'captured') {
      throw Exception('Payment is not captured.');
    }

    if (paymentAmount is! num ||
        paymentAmount.toInt() != transaction.amountPaise) {
      throw Exception('Payment amount mismatch.');
    }

    var shouldSendPaymentPush = false;

    final updatedBooking = await session.db.transaction(
      (transactionDb) async {
        final currentPayment = await PaymentTransaction.db.findById(
          session,
          transaction.id!,
          transaction: transactionDb,
        );

        if (currentPayment == null) {
          throw Exception('Payment transaction disappeared.');
        }

        if (currentPayment.status == 'Verified') {
          final currentBooking = await Booking.db.findById(
            session,
            bookingId,
            transaction: transactionDb,
          );

          if (currentBooking == null) {
            throw Exception('Booking not found.');
          }

          return currentBooking;
        }

        currentPayment.providerPaymentId = razorpayPaymentId;
        currentPayment.providerSignature = razorpaySignature;
        currentPayment.status = 'Verified';
        currentPayment.updatedAt = DateTime.now();

        shouldSendPaymentPush = true;

        await PaymentTransaction.db.updateRow(
          session,
          currentPayment,
          transaction: transactionDb,
        );

        final currentBooking = await Booking.db.findById(
          session,
          bookingId,
          transaction: transactionDb,
        );

        if (currentBooking == null) {
          throw Exception('Booking not found.');
        }

        currentBooking.status = 'Confirmed';
        currentBooking.paymentStatus = 'Paid';

        final savedBooking = await Booking.db.updateRow(
          session,
          currentBooking,
          transaction: transactionDb,
        );

        await Notification.db.insertRow(
          session,
          Notification(
            userId: uid,
            title: 'Payment Successful',
            message: 'Payment received for booking #$bookingId.',
            type: 'payment',
            isRead: false,
            createdAt: DateTime.now(),
          ),
          transaction: transactionDb,
        );

        return savedBooking;
      },
    );

    if (shouldSendPaymentPush) {
      await FirebasePushService.sendToUser(
        session,
        userId: uid,
        title: 'Payment Successful',
        body: 'Payment received for booking #$bookingId.',
        data: {
          'type': 'payment_success',
          'bookingId': '$bookingId',
        },
      );
    }

    return updatedBooking;
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;

    var result = 0;

    for (var i = 0; i < a.length; i++) {
      result |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }

    return result == 0;
  }
}
