import 'dart:async';
import 'package:razorpay_flutter/razorpay_flutter.dart';

const bool razorpaySupported = true;

class RazorpayPaymentResult {
  final String paymentId;
  final String orderId;
  final String signature;

  const RazorpayPaymentResult({
    required this.paymentId,
    required this.orderId,
    required this.signature,
  });
}

Future<RazorpayPaymentResult> openRazorpayCheckout({
  required String keyId,
  required String orderId,
  required int amountPaise,
  required String name,
  required String email,
  required String mobile,
  required String description,
}) async {
  final razorpay = Razorpay();
  final completer = Completer<RazorpayPaymentResult>();

  razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS,
      (PaymentSuccessResponse response) {
    final paymentId = response.paymentId;
    final returnedOrderId = response.orderId;
    final signature = response.signature;

    if (paymentId == null || returnedOrderId == null || signature == null) {
      if (!completer.isCompleted) {
        completer.completeError(Exception('Incomplete Razorpay response.'));
      }
      return;
    }

    if (!completer.isCompleted) {
      completer.complete(
        RazorpayPaymentResult(
          paymentId: paymentId,
          orderId: returnedOrderId,
          signature: signature,
        ),
      );
    }
  });

  razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse response) {
    if (!completer.isCompleted) {
      completer.completeError(
        Exception(response.message ?? 'Payment failed or cancelled.'),
      );
    }
  });

  try {
    razorpay.open({
      'key': keyId,
      'order_id': orderId,
      'amount': amountPaise,
      'currency': 'INR',
      'name': 'Tourvia',
      'description': description,
      'prefill': {
        'name': name,
        'email': email,
        'contact': mobile,
      },
    });

    return await completer.future;
  } finally {
    razorpay.clear();
  }
}
