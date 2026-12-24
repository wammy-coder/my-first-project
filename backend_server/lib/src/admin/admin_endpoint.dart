import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class AdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<void> _admin(Session s) async {
    final uid = s.authenticated?.userIdentifier;
    if (uid == null) throw Exception('Authentication required.');
    final p = await UserProfile.db.findFirstRow(
      s,
      where: (t) => t.userId.equals(uid),
    );
    if (p == null || p.role.toLowerCase() != 'admin') {
      throw Exception('Admin access required.');
    }
  }

  Future<Map<String, int>> getDashboardStats(Session s) async {
    await _admin(s);
    return {
      'tours': await Tour.db.count(s),
      'categories': await Category.db.count(s),
      'users': await UserProfile.db.count(s),
      'bookings': await Booking.db.count(s),
      'vendors': await Vendor.db.count(s),
      'reviews': await Review.db.count(s),
    };
  }

  Future<double> getTotalRevenue(Session s) async {
    await _admin(s);
    final list = await Booking.db.find(s);
    return list
        .where(
          (b) =>
              b.status.toLowerCase() != 'cancelled' &&
              b.paymentStatus.toLowerCase() == 'paid',
        )
        .fold<double>(0, (sum, b) => sum + b.totalAmount);
  }

  Future<Map<String, int>> getMonthlyBookingCounts(Session s) async {
    await _admin(s);
    final list = await Booking.db.find(s);
    final out = <String, int>{};
    for (final b in list) {
      final k =
          '${b.createdAt.year}-${b.createdAt.month.toString().padLeft(2, '0')}';
      out[k] = (out[k] ?? 0) + 1;
    }
    return out;
  }

  Future<Map<String, int>> getTopDestinations(Session s) async {
    await _admin(s);
    final list = await Booking.db.find(s);
    final out = <String, int>{};
    for (final b in list) {
      out[b.tourTitle] = (out[b.tourTitle] ?? 0) + 1;
    }
    return out;
  }

  Future<Map<String, int>> getUserGrowth(Session s) async {
    await _admin(s);
    final list = await UserProfile.db.find(s);
    final out = <String, int>{};
    for (final u in list) {
      final k =
          '${u.createdAt.year}-${u.createdAt.month.toString().padLeft(2, '0')}';
      out[k] = (out[k] ?? 0) + 1;
    }
    return out;
  }

  Future<List<UserProfile>> getAllUsers(Session s) async {
    await _admin(s);
    return UserProfile.db.find(
      s,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<UserProfile> setUserBlocked(
    Session s,
    String userId,
    bool blocked,
  ) async {
    await _admin(s);
    final u = await UserProfile.db.findFirstRow(
      s,
      where: (t) => t.userId.equals(userId),
    );
    if (u == null) throw Exception('User not found.');
    u.blocked = blocked;
    u.updatedAt = DateTime.now();
    return UserProfile.db.updateRow(s, u);
  }

  Future<List<Booking>> getUserBookings(Session s, String userId) async {
    await _admin(s);
    return Booking.db.find(
      s,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<List<Tour>> getAllToursForAdmin(Session s) async {
    await _admin(s);
    return Tour.db.find(s, orderBy: (t) => t.title);
  }

  Future<Tour> createTour(Session s, Tour tour) async {
    await _admin(s);
    return Tour.db.insertRow(s, tour);
  }

  Future<Tour> updateTour(Session s, Tour tour) async {
    await _admin(s);
    return Tour.db.updateRow(s, tour);
  }

  Future<bool> deleteTour(Session s, int id) async {
    await _admin(s);
    final x = await Tour.db.findById(s, id);
    if (x == null) return false;
    await Tour.db.deleteRow(s, x);
    return true;
  }

  Future<List<TourSlot>> getTourSlots(Session s, int tourId) async {
    await _admin(s);
    return TourSlot.db.find(
      s,
      where: (t) => t.tourId.equals(tourId),
      orderBy: (t) => t.date,
    );
  }

  Future<TourSlot> createTourSlot(
    Session s,
    int tourId,
    DateTime date,
    int slots,
  ) async {
    await _admin(s);
    if (slots < 0) throw Exception('Slots cannot be negative.');
    return TourSlot.db.insertRow(
      s,
      TourSlot(tourId: tourId, date: date, slots: slots, active: true),
    );
  }

  Future<TourSlot> updateTourSlot(Session s, TourSlot slot) async {
    await _admin(s);
    if (slot.slots < 0) throw Exception('Slots cannot be negative.');
    return TourSlot.db.updateRow(s, slot);
  }

  Future<bool> deleteTourSlot(Session s, int id) async {
    await _admin(s);
    final x = await TourSlot.db.findById(s, id);
    if (x == null) return false;
    await TourSlot.db.deleteRow(s, x);
    return true;
  }

  Future<List<Category>> getAllCategories(Session s) async {
    await _admin(s);
    return Category.db.find(s, orderBy: (t) => t.name);
  }

  Future<Category> createCategory(Session s, Category c) async {
    await _admin(s);
    return Category.db.insertRow(s, c);
  }

  Future<Category> updateCategory(Session s, Category c) async {
    await _admin(s);
    return Category.db.updateRow(s, c);
  }

  Future<bool> deleteCategory(Session s, int id) async {
    await _admin(s);
    final x = await Category.db.findById(s, id);
    if (x == null) return false;
    await Category.db.deleteRow(s, x);
    return true;
  }

  Future<List<Booking>> getAllBookings(Session s) async {
    await _admin(s);
    return Booking.db.find(
      s,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<Booking> updateBookingStatus(
    Session s,
    int bookingId,
    String status,
    String paymentStatus,
  ) async {
    await _admin(s);
    final b = await Booking.db.findById(s, bookingId);
    if (b == null) throw Exception('Booking not found.');
    b.status = status;
    b.paymentStatus = paymentStatus;
    final out = await Booking.db.updateRow(s, b);
    await Notification.db.insertRow(
      s,
      Notification(
        userId: b.userId,
        title: 'Booking Updated',
        message: 'Booking #${b.id} status: $status.',
        type: 'booking',
        isRead: false,
        createdAt: DateTime.now(),
      ),
    );
    return out;
  }

  Future<RefundRequest> createRefundRequest(
    Session s,
    int bookingId,
    String? reason,
  ) async {
    await _admin(s);
    final b = await Booking.db.findById(s, bookingId);
    if (b == null) throw Exception('Booking not found.');
    final old = await RefundRequest.db.findFirstRow(
      s,
      where: (t) => t.bookingId.equals(bookingId),
    );
    if (old != null) return old;
    final r = await RefundRequest.db.insertRow(
      s,
      RefundRequest(
        bookingId: bookingId,
        userId: b.userId,
        amount: b.totalAmount,
        status: 'Requested',
        reason: reason,
        gatewayRefundId: null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );
    b.status = 'Refund Requested';
    await Booking.db.updateRow(s, b);
    return r;
  }

  Future<List<RefundRequest>> getRefundRequests(Session s) async {
    await _admin(s);
    return RefundRequest.db.find(
      s,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<RefundRequest> updateRefundStatus(
    Session s,
    int refundId,
    String status,
    String? gatewayRefundId,
  ) async {
    await _admin(s);
    final r = await RefundRequest.db.findById(s, refundId);
    if (r == null) throw Exception('Refund request not found.');
    r.status = status;
    r.gatewayRefundId = gatewayRefundId;
    r.updatedAt = DateTime.now();
    final out = await RefundRequest.db.updateRow(s, r);
    final b = await Booking.db.findById(s, r.bookingId);
    if (b != null && status.toLowerCase() == 'processed') {
      b.status = 'Refunded';
      b.paymentStatus = 'Refunded';
      await Booking.db.updateRow(s, b);
    }
    return out;
  }

  Future<List<Vendor>> getVendors(Session s) async {
    await _admin(s);
    return Vendor.db.find(
      s,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<Vendor> createVendor(
    Session s,
    String name,
    String type,
    String contactName,
    String phone,
    String? email,
    double commissionPercent,
  ) async {
    await _admin(s);
    return Vendor.db.insertRow(
      s,
      Vendor(
        name: name,
        type: type,
        contactName: contactName,
        phone: phone,
        email: email,
        commissionPercent: commissionPercent,
        active: true,
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<Vendor> updateVendor(Session s, Vendor vendor) async {
    await _admin(s);
    return Vendor.db.updateRow(s, vendor);
  }

  Future<bool> deleteVendor(Session s, int id) async {
    await _admin(s);
    final x = await Vendor.db.findById(s, id);
    if (x == null) return false;
    await Vendor.db.deleteRow(s, x);
    return true;
  }

  Future<List<ContentItem>> getContentItems(Session s) async {
    await _admin(s);
    return ContentItem.db.find(
      s,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<ContentItem> createContentItem(
    Session s,
    String title,
    String? subtitle,
    String? imageUrl,
    String type,
  ) async {
    await _admin(s);
    return ContentItem.db.insertRow(
      s,
      ContentItem(
        title: title,
        subtitle: subtitle,
        imageUrl: imageUrl,
        type: type,
        active: true,
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<ContentItem> updateContentItem(Session s, ContentItem item) async {
    await _admin(s);
    return ContentItem.db.updateRow(s, item);
  }

  Future<bool> deleteContentItem(Session s, int id) async {
    await _admin(s);
    final x = await ContentItem.db.findById(s, id);
    if (x == null) return false;
    await ContentItem.db.deleteRow(s, x);
    return true;
  }

  Future<List<Review>> getReviews(Session s) async {
    await _admin(s);
    return Review.db.find(
      s,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<Review> moderateReview(Session s, int reviewId, String status) async {
    await _admin(s);
    final r = await Review.db.findById(s, reviewId);
    if (r == null) throw Exception('Review not found.');
    r.status = status;
    return Review.db.updateRow(s, r);
  }

  Future<bool> deleteReview(Session s, int reviewId) async {
    await _admin(s);
    final r = await Review.db.findById(s, reviewId);
    if (r == null) return false;
    await Review.db.deleteRow(s, r);
    return true;
  }
}
