/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'dart:async' as _i2;
import 'package:tourvia_backend_client/src/protocol/user_profile.dart' as _i3;
import 'package:tourvia_backend_client/src/protocol/booking.dart' as _i4;
import 'package:tourvia_backend_client/src/protocol/tour.dart' as _i5;
import 'package:tourvia_backend_client/src/protocol/tour_slot.dart' as _i6;
import 'package:tourvia_backend_client/src/protocol/category.dart' as _i7;
import 'package:tourvia_backend_client/src/protocol/refund_request.dart' as _i8;
import 'package:tourvia_backend_client/src/protocol/vendor.dart' as _i9;
import 'package:tourvia_backend_client/src/protocol/content_item.dart' as _i10;
import 'package:tourvia_backend_client/src/protocol/review.dart' as _i11;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i12;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i13;
import 'package:tourvia_backend_client/src/protocol/cart_item.dart' as _i14;
import 'package:tourvia_backend_client/src/protocol/greetings/greeting.dart'
    as _i15;
import 'package:tourvia_backend_client/src/protocol/notification.dart' as _i16;
import 'package:tourvia_backend_client/src/protocol/payment_order_response.dart'
    as _i17;
import 'package:tourvia_backend_client/src/protocol/wishlist_item.dart' as _i18;
import 'protocol.dart' as _i19;

/// {@category Endpoint}
class EndpointAdmin extends _i1.EndpointRef {
  EndpointAdmin(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  _i2.Future<Map<String, int>> getDashboardStats() =>
      caller.callServerEndpoint<Map<String, int>>(
        'admin',
        'getDashboardStats',
        {},
      );

  _i2.Future<double> getTotalRevenue() => caller.callServerEndpoint<double>(
    'admin',
    'getTotalRevenue',
    {},
  );

  _i2.Future<Map<String, int>> getMonthlyBookingCounts() =>
      caller.callServerEndpoint<Map<String, int>>(
        'admin',
        'getMonthlyBookingCounts',
        {},
      );

  _i2.Future<Map<String, int>> getTopDestinations() =>
      caller.callServerEndpoint<Map<String, int>>(
        'admin',
        'getTopDestinations',
        {},
      );

  _i2.Future<Map<String, int>> getUserGrowth() =>
      caller.callServerEndpoint<Map<String, int>>(
        'admin',
        'getUserGrowth',
        {},
      );

  _i2.Future<List<_i3.UserProfile>> getAllUsers() =>
      caller.callServerEndpoint<List<_i3.UserProfile>>(
        'admin',
        'getAllUsers',
        {},
      );

  _i2.Future<_i3.UserProfile> setUserBlocked(
    String userId,
    bool blocked,
  ) => caller.callServerEndpoint<_i3.UserProfile>(
    'admin',
    'setUserBlocked',
    {
      'userId': userId,
      'blocked': blocked,
    },
  );

  _i2.Future<List<_i4.Booking>> getUserBookings(String userId) =>
      caller.callServerEndpoint<List<_i4.Booking>>(
        'admin',
        'getUserBookings',
        {'userId': userId},
      );

  _i2.Future<List<_i5.Tour>> getAllToursForAdmin() =>
      caller.callServerEndpoint<List<_i5.Tour>>(
        'admin',
        'getAllToursForAdmin',
        {},
      );

  _i2.Future<_i5.Tour> createTour(_i5.Tour tour) =>
      caller.callServerEndpoint<_i5.Tour>(
        'admin',
        'createTour',
        {'tour': tour},
      );

  _i2.Future<_i5.Tour> updateTour(_i5.Tour tour) =>
      caller.callServerEndpoint<_i5.Tour>(
        'admin',
        'updateTour',
        {'tour': tour},
      );

  _i2.Future<bool> deleteTour(int id) => caller.callServerEndpoint<bool>(
    'admin',
    'deleteTour',
    {'id': id},
  );

  _i2.Future<List<_i6.TourSlot>> getTourSlots(int tourId) =>
      caller.callServerEndpoint<List<_i6.TourSlot>>(
        'admin',
        'getTourSlots',
        {'tourId': tourId},
      );

  _i2.Future<_i6.TourSlot> createTourSlot(
    int tourId,
    DateTime date,
    int slots,
  ) => caller.callServerEndpoint<_i6.TourSlot>(
    'admin',
    'createTourSlot',
    {
      'tourId': tourId,
      'date': date,
      'slots': slots,
    },
  );

  _i2.Future<_i6.TourSlot> updateTourSlot(_i6.TourSlot slot) =>
      caller.callServerEndpoint<_i6.TourSlot>(
        'admin',
        'updateTourSlot',
        {'slot': slot},
      );

  _i2.Future<bool> deleteTourSlot(int id) => caller.callServerEndpoint<bool>(
    'admin',
    'deleteTourSlot',
    {'id': id},
  );

  _i2.Future<List<_i7.Category>> getAllCategories() =>
      caller.callServerEndpoint<List<_i7.Category>>(
        'admin',
        'getAllCategories',
        {},
      );

  _i2.Future<_i7.Category> createCategory(_i7.Category c) =>
      caller.callServerEndpoint<_i7.Category>(
        'admin',
        'createCategory',
        {'c': c},
      );

  _i2.Future<_i7.Category> updateCategory(_i7.Category c) =>
      caller.callServerEndpoint<_i7.Category>(
        'admin',
        'updateCategory',
        {'c': c},
      );

  _i2.Future<bool> deleteCategory(int id) => caller.callServerEndpoint<bool>(
    'admin',
    'deleteCategory',
    {'id': id},
  );

  _i2.Future<List<_i4.Booking>> getAllBookings() =>
      caller.callServerEndpoint<List<_i4.Booking>>(
        'admin',
        'getAllBookings',
        {},
      );

  _i2.Future<_i4.Booking> updateBookingStatus(
    int bookingId,
    String status,
    String paymentStatus,
  ) => caller.callServerEndpoint<_i4.Booking>(
    'admin',
    'updateBookingStatus',
    {
      'bookingId': bookingId,
      'status': status,
      'paymentStatus': paymentStatus,
    },
  );

  _i2.Future<_i8.RefundRequest> createRefundRequest(
    int bookingId,
    String? reason,
  ) => caller.callServerEndpoint<_i8.RefundRequest>(
    'admin',
    'createRefundRequest',
    {
      'bookingId': bookingId,
      'reason': reason,
    },
  );

  _i2.Future<List<_i8.RefundRequest>> getRefundRequests() =>
      caller.callServerEndpoint<List<_i8.RefundRequest>>(
        'admin',
        'getRefundRequests',
        {},
      );

  _i2.Future<_i8.RefundRequest> updateRefundStatus(
    int refundId,
    String status,
    String? gatewayRefundId,
  ) => caller.callServerEndpoint<_i8.RefundRequest>(
    'admin',
    'updateRefundStatus',
    {
      'refundId': refundId,
      'status': status,
      'gatewayRefundId': gatewayRefundId,
    },
  );

  _i2.Future<List<_i9.Vendor>> getVendors() =>
      caller.callServerEndpoint<List<_i9.Vendor>>(
        'admin',
        'getVendors',
        {},
      );

  _i2.Future<_i9.Vendor> createVendor(
    String name,
    String type,
    String contactName,
    String phone,
    String? email,
    double commissionPercent,
  ) => caller.callServerEndpoint<_i9.Vendor>(
    'admin',
    'createVendor',
    {
      'name': name,
      'type': type,
      'contactName': contactName,
      'phone': phone,
      'email': email,
      'commissionPercent': commissionPercent,
    },
  );

  _i2.Future<_i9.Vendor> updateVendor(_i9.Vendor vendor) =>
      caller.callServerEndpoint<_i9.Vendor>(
        'admin',
        'updateVendor',
        {'vendor': vendor},
      );

  _i2.Future<bool> deleteVendor(int id) => caller.callServerEndpoint<bool>(
    'admin',
    'deleteVendor',
    {'id': id},
  );

  _i2.Future<List<_i10.ContentItem>> getContentItems() =>
      caller.callServerEndpoint<List<_i10.ContentItem>>(
        'admin',
        'getContentItems',
        {},
      );

  _i2.Future<_i10.ContentItem> createContentItem(
    String title,
    String? subtitle,
    String? imageUrl,
    String type,
  ) => caller.callServerEndpoint<_i10.ContentItem>(
    'admin',
    'createContentItem',
    {
      'title': title,
      'subtitle': subtitle,
      'imageUrl': imageUrl,
      'type': type,
    },
  );

  _i2.Future<_i10.ContentItem> updateContentItem(_i10.ContentItem item) =>
      caller.callServerEndpoint<_i10.ContentItem>(
        'admin',
        'updateContentItem',
        {'item': item},
      );

  _i2.Future<bool> deleteContentItem(int id) => caller.callServerEndpoint<bool>(
    'admin',
    'deleteContentItem',
    {'id': id},
  );

  _i2.Future<List<_i11.Review>> getReviews() =>
      caller.callServerEndpoint<List<_i11.Review>>(
        'admin',
        'getReviews',
        {},
      );

  _i2.Future<_i11.Review> moderateReview(
    int reviewId,
    String status,
  ) => caller.callServerEndpoint<_i11.Review>(
    'admin',
    'moderateReview',
    {
      'reviewId': reviewId,
      'status': status,
    },
  );

  _i2.Future<bool> deleteReview(int reviewId) =>
      caller.callServerEndpoint<bool>(
        'admin',
        'deleteReview',
        {'reviewId': reviewId},
      );
}

/// {@category Endpoint}
class EndpointEmailIdp extends _i12.EndpointEmailIdpBase {
  EndpointEmailIdp(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i2.Future<_i13.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_i13.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _i2.Future<_i1.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_i1.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _i2.Future<String> verifyRegistrationCode({
    required _i1.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _i2.Future<_i13.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_i13.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _i2.Future<_i1.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_i1.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _i2.Future<String> verifyPasswordResetCode({
    required _i1.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i2.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _i2.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _i13.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _i2.Future<_i13.AuthSuccess> refreshAccessToken({
    required String refreshToken,
  }) => caller.callServerEndpoint<_i13.AuthSuccess>(
    'jwtRefresh',
    'refreshAccessToken',
    {'refreshToken': refreshToken},
    authenticated: false,
  );
}

/// {@category Endpoint}
class EndpointBooking extends _i1.EndpointRef {
  EndpointBooking(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'booking';

  _i2.Future<_i4.Booking> createBooking({
    required int tourId,
    required String travellerName,
    required String mobile,
    required DateTime bookingDate,
    required int quantity,
  }) => caller.callServerEndpoint<_i4.Booking>(
    'booking',
    'createBooking',
    {
      'tourId': tourId,
      'travellerName': travellerName,
      'mobile': mobile,
      'bookingDate': bookingDate,
      'quantity': quantity,
    },
  );

  _i2.Future<List<_i4.Booking>> getMyBookings() =>
      caller.callServerEndpoint<List<_i4.Booking>>(
        'booking',
        'getMyBookings',
        {},
      );

  _i2.Future<_i4.Booking?> getBookingById(int id) =>
      caller.callServerEndpoint<_i4.Booking?>(
        'booking',
        'getBookingById',
        {'id': id},
      );

  _i2.Future<bool> cancelBooking(int id) => caller.callServerEndpoint<bool>(
    'booking',
    'cancelBooking',
    {'id': id},
  );
}

/// {@category Endpoint}
class EndpointCart extends _i1.EndpointRef {
  EndpointCart(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'cart';

  _i2.Future<List<_i14.CartItem>> getCart() =>
      caller.callServerEndpoint<List<_i14.CartItem>>(
        'cart',
        'getCart',
        {},
      );

  _i2.Future<_i14.CartItem> addToCart(
    int tourId,
    int quantity,
  ) => caller.callServerEndpoint<_i14.CartItem>(
    'cart',
    'addToCart',
    {
      'tourId': tourId,
      'quantity': quantity,
    },
  );

  _i2.Future<_i14.CartItem?> updateCartQuantity(
    int tourId,
    int quantity,
  ) => caller.callServerEndpoint<_i14.CartItem?>(
    'cart',
    'updateCartQuantity',
    {
      'tourId': tourId,
      'quantity': quantity,
    },
  );

  _i2.Future<bool> removeFromCart(int tourId) =>
      caller.callServerEndpoint<bool>(
        'cart',
        'removeFromCart',
        {'tourId': tourId},
      );

  _i2.Future<void> clearCart() => caller.callServerEndpoint<void>(
    'cart',
    'clearCart',
    {},
  );

  _i2.Future<double> getCartTotal() => caller.callServerEndpoint<double>(
    'cart',
    'getCartTotal',
    {},
  );
}

/// {@category Endpoint}
class EndpointCategory extends _i1.EndpointRef {
  EndpointCategory(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'category';

  _i2.Future<List<_i7.Category>> getCategories() =>
      caller.callServerEndpoint<List<_i7.Category>>(
        'category',
        'getCategories',
        {},
      );

  _i2.Future<_i7.Category?> getCategoryById(int id) =>
      caller.callServerEndpoint<_i7.Category?>(
        'category',
        'getCategoryById',
        {'id': id},
      );

  _i2.Future<_i7.Category> addCategory(_i7.Category category) =>
      caller.callServerEndpoint<_i7.Category>(
        'category',
        'addCategory',
        {'category': category},
      );

  _i2.Future<_i7.Category> updateCategory(_i7.Category category) =>
      caller.callServerEndpoint<_i7.Category>(
        'category',
        'updateCategory',
        {'category': category},
      );

  _i2.Future<bool> deleteCategory(int id) => caller.callServerEndpoint<bool>(
    'category',
    'deleteCategory',
    {'id': id},
  );

  _i2.Future<List<_i7.Category>> seedCategories() =>
      caller.callServerEndpoint<List<_i7.Category>>(
        'category',
        'seedCategories',
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i1.EndpointRef {
  EndpointGreeting(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i2.Future<_i15.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i15.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// {@category Endpoint}
class EndpointNotification extends _i1.EndpointRef {
  EndpointNotification(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  _i2.Future<List<_i16.Notification>> getNotifications() =>
      caller.callServerEndpoint<List<_i16.Notification>>(
        'notification',
        'getNotifications',
        {},
      );

  _i2.Future<int> getUnreadCount() => caller.callServerEndpoint<int>(
    'notification',
    'getUnreadCount',
    {},
  );

  _i2.Future<bool> markAsRead(int id) => caller.callServerEndpoint<bool>(
    'notification',
    'markAsRead',
    {'id': id},
  );

  _i2.Future<void> markAllAsRead() => caller.callServerEndpoint<void>(
    'notification',
    'markAllAsRead',
    {},
  );
}

/// {@category Endpoint}
class EndpointPayment extends _i1.EndpointRef {
  EndpointPayment(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'payment';

  _i2.Future<_i17.PaymentOrderResponse> createPaymentOrder(int bookingId) =>
      caller.callServerEndpoint<_i17.PaymentOrderResponse>(
        'payment',
        'createPaymentOrder',
        {'bookingId': bookingId},
      );

  _i2.Future<_i4.Booking> verifyPayment({
    required int bookingId,
    required String razorpayOrderId,
    required String razorpayPaymentId,
    required String razorpaySignature,
  }) => caller.callServerEndpoint<_i4.Booking>(
    'payment',
    'verifyPayment',
    {
      'bookingId': bookingId,
      'razorpayOrderId': razorpayOrderId,
      'razorpayPaymentId': razorpayPaymentId,
      'razorpaySignature': razorpaySignature,
    },
  );
}

/// {@category Endpoint}
class EndpointProfile extends _i1.EndpointRef {
  EndpointProfile(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  _i2.Future<_i3.UserProfile?> getProfile() =>
      caller.callServerEndpoint<_i3.UserProfile?>(
        'profile',
        'getProfile',
        {},
      );

  _i2.Future<_i3.UserProfile> saveProfile({
    required String fullName,
    required String email,
    String? phone,
    String? profileImageUrl,
  }) => caller.callServerEndpoint<_i3.UserProfile>(
    'profile',
    'saveProfile',
    {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'profileImageUrl': profileImageUrl,
    },
  );

  _i2.Future<void> saveFcmToken(String fcmToken) =>
      caller.callServerEndpoint<void>(
        'profile',
        'saveFcmToken',
        {'fcmToken': fcmToken},
      );
}

/// {@category Endpoint}
class EndpointTour extends _i1.EndpointRef {
  EndpointTour(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tour';

  _i2.Future<List<_i5.Tour>> getAllTours() =>
      caller.callServerEndpoint<List<_i5.Tour>>(
        'tour',
        'getAllTours',
        {},
      );

  _i2.Future<_i5.Tour?> getTourById(int id) =>
      caller.callServerEndpoint<_i5.Tour?>(
        'tour',
        'getTourById',
        {'id': id},
      );

  _i2.Future<List<_i5.Tour>> searchTours(String query) =>
      caller.callServerEndpoint<List<_i5.Tour>>(
        'tour',
        'searchTours',
        {'query': query},
      );

  _i2.Future<List<_i5.Tour>> getToursByCategory(String category) =>
      caller.callServerEndpoint<List<_i5.Tour>>(
        'tour',
        'getToursByCategory',
        {'category': category},
      );

  _i2.Future<_i5.Tour> addTour(_i5.Tour tour) =>
      caller.callServerEndpoint<_i5.Tour>(
        'tour',
        'addTour',
        {'tour': tour},
      );

  _i2.Future<_i5.Tour> updateTour(_i5.Tour tour) =>
      caller.callServerEndpoint<_i5.Tour>(
        'tour',
        'updateTour',
        {'tour': tour},
      );

  _i2.Future<bool> deleteTour(int id) => caller.callServerEndpoint<bool>(
    'tour',
    'deleteTour',
    {'id': id},
  );

  _i2.Future<List<_i5.Tour>> seedTours() =>
      caller.callServerEndpoint<List<_i5.Tour>>(
        'tour',
        'seedTours',
        {},
      );
}

/// {@category Endpoint}
class EndpointWishlist extends _i1.EndpointRef {
  EndpointWishlist(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'wishlist';

  _i2.Future<List<_i18.WishlistItem>> getWishlist() =>
      caller.callServerEndpoint<List<_i18.WishlistItem>>(
        'wishlist',
        'getWishlist',
        {},
      );

  _i2.Future<bool> isInWishlist(int tourId) => caller.callServerEndpoint<bool>(
    'wishlist',
    'isInWishlist',
    {'tourId': tourId},
  );

  _i2.Future<_i18.WishlistItem> addToWishlist(int tourId) =>
      caller.callServerEndpoint<_i18.WishlistItem>(
        'wishlist',
        'addToWishlist',
        {'tourId': tourId},
      );

  _i2.Future<bool> removeFromWishlist(int tourId) =>
      caller.callServerEndpoint<bool>(
        'wishlist',
        'removeFromWishlist',
        {'tourId': tourId},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _i12.Caller(client);
    serverpod_auth_core = _i13.Caller(client);
  }

  late final _i12.Caller serverpod_auth_idp;

  late final _i13.Caller serverpod_auth_core;
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i19.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    admin = EndpointAdmin(this);
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    booking = EndpointBooking(this);
    cart = EndpointCart(this);
    category = EndpointCategory(this);
    greeting = EndpointGreeting(this);
    notification = EndpointNotification(this);
    payment = EndpointPayment(this);
    profile = EndpointProfile(this);
    tour = EndpointTour(this);
    wishlist = EndpointWishlist(this);
    modules = Modules(this);
  }

  late final EndpointAdmin admin;

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointBooking booking;

  late final EndpointCart cart;

  late final EndpointCategory category;

  late final EndpointGreeting greeting;

  late final EndpointNotification notification;

  late final EndpointPayment payment;

  late final EndpointProfile profile;

  late final EndpointTour tour;

  late final EndpointWishlist wishlist;

  late final Modules modules;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
    'admin': admin,
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'booking': booking,
    'cart': cart,
    'category': category,
    'greeting': greeting,
    'notification': notification,
    'payment': payment,
    'profile': profile,
    'tour': tour,
    'wishlist': wishlist,
  };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
