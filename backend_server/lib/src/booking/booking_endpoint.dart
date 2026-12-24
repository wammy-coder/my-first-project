import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/firebase_push_service.dart';

class BookingEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _uid(Session s) {
    final id = s.authenticated?.userIdentifier;
    if (id == null) throw Exception('Authentication required.');
    return id;
  }

  Future<Booking> createBooking(
    Session s, {
    required int tourId,
    required String travellerName,
    required String mobile,
    required DateTime bookingDate,
    required int quantity,
  }) async {
    final uid = _uid(s);
    if (quantity < 1) throw Exception('Quantity must be at least 1.');
    final tour = await Tour.db.findById(s, tourId);
    if (tour == null || !tour.available) {
      throw Exception('Tour is not available.');
    }
    final booking = await Booking.db.insertRow(
      s,
      Booking(
        userId: uid,
        tourId: tour.id!,
        tourTitle: tour.title,
        location: tour.location,
        travellerName: travellerName,
        mobile: mobile,
        bookingDate: bookingDate,
        quantity: quantity,
        totalAmount: tour.price * quantity,
        status: 'Pending Payment',
        paymentStatus: 'Pending',
        createdAt: DateTime.now(),
      ),
    );
    await Notification.db.insertRow(
      s,
      Notification(
        userId: uid,
        title: 'Booking Created',
        message:
            '${tour.title} booking created. Complete payment to confirm it.',
        type: 'booking',
        isRead: false,
        createdAt: DateTime.now(),
      ),
    );

    await FirebasePushService.sendToUser(
      s,
      userId: uid,
      title: 'Booking Created',
      body: '${tour.title} booking created. Complete payment to confirm it.',
      data: {
        'type': 'booking_created',
        'bookingId': '${booking.id ?? ''}',
      },
    );

    return booking;
  }

  Future<List<Booking>> getMyBookings(Session s) => Booking.db.find(
    s,
    where: (t) => t.userId.equals(_uid(s)),
    orderBy: (t) => t.createdAt,
    orderDescending: true,
  );
  Future<Booking?> getBookingById(Session s, int id) async {
    final b = await Booking.db.findById(s, id);
    return b == null || b.userId != _uid(s) ? null : b;
  }

  Future<bool> cancelBooking(Session s, int id) async {
    final uid = _uid(s);
    final b = await Booking.db.findById(s, id);
    if (b == null || b.userId != uid) return false;
    if (b.status == 'Cancelled') return true;
    b.status = 'Cancelled';
    await Booking.db.updateRow(s, b);
    await Notification.db.insertRow(
      s,
      Notification(
        userId: uid,
        title: 'Booking Cancelled',
        message: 'Booking #$id has been cancelled.',
        type: 'booking',
        isRead: false,
        createdAt: DateTime.now(),
      ),
    );

    await FirebasePushService.sendToUser(
      s,
      userId: uid,
      title: 'Booking Cancelled',
      body: 'Booking #$id has been cancelled.',
      data: {
        'type': 'booking_cancelled',
        'bookingId': '$id',
      },
    );

    return true;
  }
}
