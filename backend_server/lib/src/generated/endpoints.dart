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

import 'package:serverpod/serverpod.dart' as _i1;
import '../admin/admin_endpoint.dart' as _i2;
import '../auth/email_idp_endpoint.dart' as _i3;
import '../auth/jwt_refresh_endpoint.dart' as _i4;
import '../booking/booking_endpoint.dart' as _i5;
import '../cart/cart_endpoint.dart' as _i6;
import '../categories/category_endpoint.dart' as _i7;
import '../greetings/greeting_endpoint.dart' as _i8;
import '../notifications/notification_endpoint.dart' as _i9;
import '../payment/payment_endpoint.dart' as _i10;
import '../profile/profile_endpoint.dart' as _i11;
import '../tours/tour_endpoint.dart' as _i12;
import '../wishlist/wishlist_endpoint.dart' as _i13;
import 'package:tourvia_backend_server/src/generated/tour.dart' as _i14;
import 'package:tourvia_backend_server/src/generated/tour_slot.dart' as _i15;
import 'package:tourvia_backend_server/src/generated/category.dart' as _i16;
import 'package:tourvia_backend_server/src/generated/vendor.dart' as _i17;
import 'package:tourvia_backend_server/src/generated/content_item.dart' as _i18;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i19;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i20;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'admin': _i2.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'emailIdp': _i3.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _i4.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'booking': _i5.BookingEndpoint()
        ..initialize(
          server,
          'booking',
          null,
        ),
      'cart': _i6.CartEndpoint()
        ..initialize(
          server,
          'cart',
          null,
        ),
      'category': _i7.CategoryEndpoint()
        ..initialize(
          server,
          'category',
          null,
        ),
      'greeting': _i8.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'notification': _i9.NotificationEndpoint()
        ..initialize(
          server,
          'notification',
          null,
        ),
      'payment': _i10.PaymentEndpoint()
        ..initialize(
          server,
          'payment',
          null,
        ),
      'profile': _i11.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'tour': _i12.TourEndpoint()
        ..initialize(
          server,
          'tour',
          null,
        ),
      'wishlist': _i13.WishlistEndpoint()
        ..initialize(
          server,
          'wishlist',
          null,
        ),
    };
    connectors['admin'] = _i1.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getDashboardStats': _i1.MethodConnector(
          name: 'getDashboardStats',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getDashboardStats(session),
        ),
        'getTotalRevenue': _i1.MethodConnector(
          name: 'getTotalRevenue',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getTotalRevenue(session),
        ),
        'getMonthlyBookingCounts': _i1.MethodConnector(
          name: 'getMonthlyBookingCounts',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getMonthlyBookingCounts(session),
        ),
        'getTopDestinations': _i1.MethodConnector(
          name: 'getTopDestinations',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getTopDestinations(session),
        ),
        'getUserGrowth': _i1.MethodConnector(
          name: 'getUserGrowth',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getUserGrowth(session),
        ),
        'getAllUsers': _i1.MethodConnector(
          name: 'getAllUsers',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint).getAllUsers(
                session,
              ),
        ),
        'setUserBlocked': _i1.MethodConnector(
          name: 'setUserBlocked',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'blocked': _i1.ParameterDescription(
              name: 'blocked',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).setUserBlocked(
                    session,
                    params['userId'],
                    params['blocked'],
                  ),
        ),
        'getUserBookings': _i1.MethodConnector(
          name: 'getUserBookings',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).getUserBookings(
                    session,
                    params['userId'],
                  ),
        ),
        'getAllToursForAdmin': _i1.MethodConnector(
          name: 'getAllToursForAdmin',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getAllToursForAdmin(session),
        ),
        'createTour': _i1.MethodConnector(
          name: 'createTour',
          params: {
            'tour': _i1.ParameterDescription(
              name: 'tour',
              type: _i1.getType<_i14.Tour>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint).createTour(
                session,
                params['tour'],
              ),
        ),
        'updateTour': _i1.MethodConnector(
          name: 'updateTour',
          params: {
            'tour': _i1.ParameterDescription(
              name: 'tour',
              type: _i1.getType<_i14.Tour>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint).updateTour(
                session,
                params['tour'],
              ),
        ),
        'deleteTour': _i1.MethodConnector(
          name: 'deleteTour',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint).deleteTour(
                session,
                params['id'],
              ),
        ),
        'getTourSlots': _i1.MethodConnector(
          name: 'getTourSlots',
          params: {
            'tourId': _i1.ParameterDescription(
              name: 'tourId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint).getTourSlots(
                session,
                params['tourId'],
              ),
        ),
        'createTourSlot': _i1.MethodConnector(
          name: 'createTourSlot',
          params: {
            'tourId': _i1.ParameterDescription(
              name: 'tourId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'date': _i1.ParameterDescription(
              name: 'date',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'slots': _i1.ParameterDescription(
              name: 'slots',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).createTourSlot(
                    session,
                    params['tourId'],
                    params['date'],
                    params['slots'],
                  ),
        ),
        'updateTourSlot': _i1.MethodConnector(
          name: 'updateTourSlot',
          params: {
            'slot': _i1.ParameterDescription(
              name: 'slot',
              type: _i1.getType<_i15.TourSlot>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).updateTourSlot(
                    session,
                    params['slot'],
                  ),
        ),
        'deleteTourSlot': _i1.MethodConnector(
          name: 'deleteTourSlot',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).deleteTourSlot(
                    session,
                    params['id'],
                  ),
        ),
        'getAllCategories': _i1.MethodConnector(
          name: 'getAllCategories',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getAllCategories(session),
        ),
        'createCategory': _i1.MethodConnector(
          name: 'createCategory',
          params: {
            'c': _i1.ParameterDescription(
              name: 'c',
              type: _i1.getType<_i16.Category>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).createCategory(
                    session,
                    params['c'],
                  ),
        ),
        'updateCategory': _i1.MethodConnector(
          name: 'updateCategory',
          params: {
            'c': _i1.ParameterDescription(
              name: 'c',
              type: _i1.getType<_i16.Category>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).updateCategory(
                    session,
                    params['c'],
                  ),
        ),
        'deleteCategory': _i1.MethodConnector(
          name: 'deleteCategory',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).deleteCategory(
                    session,
                    params['id'],
                  ),
        ),
        'getAllBookings': _i1.MethodConnector(
          name: 'getAllBookings',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getAllBookings(session),
        ),
        'updateBookingStatus': _i1.MethodConnector(
          name: 'updateBookingStatus',
          params: {
            'bookingId': _i1.ParameterDescription(
              name: 'bookingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'paymentStatus': _i1.ParameterDescription(
              name: 'paymentStatus',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).updateBookingStatus(
                    session,
                    params['bookingId'],
                    params['status'],
                    params['paymentStatus'],
                  ),
        ),
        'createRefundRequest': _i1.MethodConnector(
          name: 'createRefundRequest',
          params: {
            'bookingId': _i1.ParameterDescription(
              name: 'bookingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'reason': _i1.ParameterDescription(
              name: 'reason',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).createRefundRequest(
                    session,
                    params['bookingId'],
                    params['reason'],
                  ),
        ),
        'getRefundRequests': _i1.MethodConnector(
          name: 'getRefundRequests',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getRefundRequests(session),
        ),
        'updateRefundStatus': _i1.MethodConnector(
          name: 'updateRefundStatus',
          params: {
            'refundId': _i1.ParameterDescription(
              name: 'refundId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'gatewayRefundId': _i1.ParameterDescription(
              name: 'gatewayRefundId',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).updateRefundStatus(
                    session,
                    params['refundId'],
                    params['status'],
                    params['gatewayRefundId'],
                  ),
        ),
        'getVendors': _i1.MethodConnector(
          name: 'getVendors',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).getVendors(session),
        ),
        'createVendor': _i1.MethodConnector(
          name: 'createVendor',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'type': _i1.ParameterDescription(
              name: 'type',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'contactName': _i1.ParameterDescription(
              name: 'contactName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'phone': _i1.ParameterDescription(
              name: 'phone',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'commissionPercent': _i1.ParameterDescription(
              name: 'commissionPercent',
              type: _i1.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint).createVendor(
                session,
                params['name'],
                params['type'],
                params['contactName'],
                params['phone'],
                params['email'],
                params['commissionPercent'],
              ),
        ),
        'updateVendor': _i1.MethodConnector(
          name: 'updateVendor',
          params: {
            'vendor': _i1.ParameterDescription(
              name: 'vendor',
              type: _i1.getType<_i17.Vendor>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint).updateVendor(
                session,
                params['vendor'],
              ),
        ),
        'deleteVendor': _i1.MethodConnector(
          name: 'deleteVendor',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint).deleteVendor(
                session,
                params['id'],
              ),
        ),
        'getContentItems': _i1.MethodConnector(
          name: 'getContentItems',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint)
                  .getContentItems(session),
        ),
        'createContentItem': _i1.MethodConnector(
          name: 'createContentItem',
          params: {
            'title': _i1.ParameterDescription(
              name: 'title',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'subtitle': _i1.ParameterDescription(
              name: 'subtitle',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'imageUrl': _i1.ParameterDescription(
              name: 'imageUrl',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'type': _i1.ParameterDescription(
              name: 'type',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).createContentItem(
                    session,
                    params['title'],
                    params['subtitle'],
                    params['imageUrl'],
                    params['type'],
                  ),
        ),
        'updateContentItem': _i1.MethodConnector(
          name: 'updateContentItem',
          params: {
            'item': _i1.ParameterDescription(
              name: 'item',
              type: _i1.getType<_i18.ContentItem>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).updateContentItem(
                    session,
                    params['item'],
                  ),
        ),
        'deleteContentItem': _i1.MethodConnector(
          name: 'deleteContentItem',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).deleteContentItem(
                    session,
                    params['id'],
                  ),
        ),
        'getReviews': _i1.MethodConnector(
          name: 'getReviews',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).getReviews(session),
        ),
        'moderateReview': _i1.MethodConnector(
          name: 'moderateReview',
          params: {
            'reviewId': _i1.ParameterDescription(
              name: 'reviewId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i2.AdminEndpoint).moderateReview(
                    session,
                    params['reviewId'],
                    params['status'],
                  ),
        ),
        'deleteReview': _i1.MethodConnector(
          name: 'deleteReview',
          params: {
            'reviewId': _i1.ParameterDescription(
              name: 'reviewId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i2.AdminEndpoint).deleteReview(
                session,
                params['reviewId'],
              ),
        ),
      },
    );
    connectors['emailIdp'] = _i1.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _i1.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _i1.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _i1.ParameterDescription(
              name: 'accountRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _i1.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _i1.ParameterDescription(
              name: 'registrationToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _i1.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _i1.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _i1.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _i1.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _i1.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _i1.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i3.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _i1.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _i1.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['jwtRefresh'] as _i4.JwtRefreshEndpoint)
                  .refreshAccessToken(
                    session,
                    refreshToken: params['refreshToken'],
                  ),
        ),
      },
    );
    connectors['booking'] = _i1.EndpointConnector(
      name: 'booking',
      endpoint: endpoints['booking']!,
      methodConnectors: {
        'createBooking': _i1.MethodConnector(
          name: 'createBooking',
          params: {
            'tourId': _i1.ParameterDescription(
              name: 'tourId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'travellerName': _i1.ParameterDescription(
              name: 'travellerName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'mobile': _i1.ParameterDescription(
              name: 'mobile',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'bookingDate': _i1.ParameterDescription(
              name: 'bookingDate',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'quantity': _i1.ParameterDescription(
              name: 'quantity',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['booking'] as _i5.BookingEndpoint).createBooking(
                    session,
                    tourId: params['tourId'],
                    travellerName: params['travellerName'],
                    mobile: params['mobile'],
                    bookingDate: params['bookingDate'],
                    quantity: params['quantity'],
                  ),
        ),
        'getMyBookings': _i1.MethodConnector(
          name: 'getMyBookings',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i5.BookingEndpoint)
                  .getMyBookings(session),
        ),
        'getBookingById': _i1.MethodConnector(
          name: 'getBookingById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['booking'] as _i5.BookingEndpoint).getBookingById(
                    session,
                    params['id'],
                  ),
        ),
        'cancelBooking': _i1.MethodConnector(
          name: 'cancelBooking',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['booking'] as _i5.BookingEndpoint).cancelBooking(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['cart'] = _i1.EndpointConnector(
      name: 'cart',
      endpoint: endpoints['cart']!,
      methodConnectors: {
        'getCart': _i1.MethodConnector(
          name: 'getCart',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cart'] as _i6.CartEndpoint).getCart(session),
        ),
        'addToCart': _i1.MethodConnector(
          name: 'addToCart',
          params: {
            'tourId': _i1.ParameterDescription(
              name: 'tourId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'quantity': _i1.ParameterDescription(
              name: 'quantity',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cart'] as _i6.CartEndpoint).addToCart(
                session,
                params['tourId'],
                params['quantity'],
              ),
        ),
        'updateCartQuantity': _i1.MethodConnector(
          name: 'updateCartQuantity',
          params: {
            'tourId': _i1.ParameterDescription(
              name: 'tourId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'quantity': _i1.ParameterDescription(
              name: 'quantity',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cart'] as _i6.CartEndpoint).updateCartQuantity(
                    session,
                    params['tourId'],
                    params['quantity'],
                  ),
        ),
        'removeFromCart': _i1.MethodConnector(
          name: 'removeFromCart',
          params: {
            'tourId': _i1.ParameterDescription(
              name: 'tourId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['cart'] as _i6.CartEndpoint).removeFromCart(
                session,
                params['tourId'],
              ),
        ),
        'clearCart': _i1.MethodConnector(
          name: 'clearCart',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cart'] as _i6.CartEndpoint).clearCart(session),
        ),
        'getCartTotal': _i1.MethodConnector(
          name: 'getCartTotal',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['cart'] as _i6.CartEndpoint).getCartTotal(session),
        ),
      },
    );
    connectors['category'] = _i1.EndpointConnector(
      name: 'category',
      endpoint: endpoints['category']!,
      methodConnectors: {
        'getCategories': _i1.MethodConnector(
          name: 'getCategories',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['category'] as _i7.CategoryEndpoint)
                  .getCategories(session),
        ),
        'getCategoryById': _i1.MethodConnector(
          name: 'getCategoryById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['category'] as _i7.CategoryEndpoint)
                  .getCategoryById(
                    session,
                    params['id'],
                  ),
        ),
        'addCategory': _i1.MethodConnector(
          name: 'addCategory',
          params: {
            'category': _i1.ParameterDescription(
              name: 'category',
              type: _i1.getType<_i16.Category>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['category'] as _i7.CategoryEndpoint).addCategory(
                    session,
                    params['category'],
                  ),
        ),
        'updateCategory': _i1.MethodConnector(
          name: 'updateCategory',
          params: {
            'category': _i1.ParameterDescription(
              name: 'category',
              type: _i1.getType<_i16.Category>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['category'] as _i7.CategoryEndpoint)
                  .updateCategory(
                    session,
                    params['category'],
                  ),
        ),
        'deleteCategory': _i1.MethodConnector(
          name: 'deleteCategory',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['category'] as _i7.CategoryEndpoint)
                  .deleteCategory(
                    session,
                    params['id'],
                  ),
        ),
        'seedCategories': _i1.MethodConnector(
          name: 'seedCategories',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['category'] as _i7.CategoryEndpoint)
                  .seedCategories(session),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['greeting'] as _i8.GreetingEndpoint).hello(
                session,
                params['name'],
              ),
        ),
      },
    );
    connectors['notification'] = _i1.EndpointConnector(
      name: 'notification',
      endpoint: endpoints['notification']!,
      methodConnectors: {
        'getNotifications': _i1.MethodConnector(
          name: 'getNotifications',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['notification'] as _i9.NotificationEndpoint)
                  .getNotifications(session),
        ),
        'getUnreadCount': _i1.MethodConnector(
          name: 'getUnreadCount',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['notification'] as _i9.NotificationEndpoint)
                  .getUnreadCount(session),
        ),
        'markAsRead': _i1.MethodConnector(
          name: 'markAsRead',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['notification'] as _i9.NotificationEndpoint)
                  .markAsRead(
                    session,
                    params['id'],
                  ),
        ),
        'markAllAsRead': _i1.MethodConnector(
          name: 'markAllAsRead',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['notification'] as _i9.NotificationEndpoint)
                  .markAllAsRead(session),
        ),
      },
    );
    connectors['payment'] = _i1.EndpointConnector(
      name: 'payment',
      endpoint: endpoints['payment']!,
      methodConnectors: {
        'createPaymentOrder': _i1.MethodConnector(
          name: 'createPaymentOrder',
          params: {
            'bookingId': _i1.ParameterDescription(
              name: 'bookingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['payment'] as _i10.PaymentEndpoint)
                  .createPaymentOrder(
                    session,
                    params['bookingId'],
                  ),
        ),
        'verifyPayment': _i1.MethodConnector(
          name: 'verifyPayment',
          params: {
            'bookingId': _i1.ParameterDescription(
              name: 'bookingId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'razorpayOrderId': _i1.ParameterDescription(
              name: 'razorpayOrderId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'razorpayPaymentId': _i1.ParameterDescription(
              name: 'razorpayPaymentId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'razorpaySignature': _i1.ParameterDescription(
              name: 'razorpaySignature',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['payment'] as _i10.PaymentEndpoint).verifyPayment(
                    session,
                    bookingId: params['bookingId'],
                    razorpayOrderId: params['razorpayOrderId'],
                    razorpayPaymentId: params['razorpayPaymentId'],
                    razorpaySignature: params['razorpaySignature'],
                  ),
        ),
      },
    );
    connectors['profile'] = _i1.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getProfile': _i1.MethodConnector(
          name: 'getProfile',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i11.ProfileEndpoint)
                  .getProfile(session),
        ),
        'saveProfile': _i1.MethodConnector(
          name: 'saveProfile',
          params: {
            'fullName': _i1.ParameterDescription(
              name: 'fullName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'phone': _i1.ParameterDescription(
              name: 'phone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'profileImageUrl': _i1.ParameterDescription(
              name: 'profileImageUrl',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i11.ProfileEndpoint).saveProfile(
                    session,
                    fullName: params['fullName'],
                    email: params['email'],
                    phone: params['phone'],
                    profileImageUrl: params['profileImageUrl'],
                  ),
        ),
        'saveFcmToken': _i1.MethodConnector(
          name: 'saveFcmToken',
          params: {
            'fcmToken': _i1.ParameterDescription(
              name: 'fcmToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i11.ProfileEndpoint).saveFcmToken(
                    session,
                    params['fcmToken'],
                  ),
        ),
      },
    );
    connectors['tour'] = _i1.EndpointConnector(
      name: 'tour',
      endpoint: endpoints['tour']!,
      methodConnectors: {
        'getAllTours': _i1.MethodConnector(
          name: 'getAllTours',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tour'] as _i12.TourEndpoint).getAllTours(session),
        ),
        'getTourById': _i1.MethodConnector(
          name: 'getTourById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tour'] as _i12.TourEndpoint).getTourById(
                session,
                params['id'],
              ),
        ),
        'searchTours': _i1.MethodConnector(
          name: 'searchTours',
          params: {
            'query': _i1.ParameterDescription(
              name: 'query',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tour'] as _i12.TourEndpoint).searchTours(
                session,
                params['query'],
              ),
        ),
        'getToursByCategory': _i1.MethodConnector(
          name: 'getToursByCategory',
          params: {
            'category': _i1.ParameterDescription(
              name: 'category',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tour'] as _i12.TourEndpoint).getToursByCategory(
                    session,
                    params['category'],
                  ),
        ),
        'addTour': _i1.MethodConnector(
          name: 'addTour',
          params: {
            'tour': _i1.ParameterDescription(
              name: 'tour',
              type: _i1.getType<_i14.Tour>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tour'] as _i12.TourEndpoint).addTour(
                session,
                params['tour'],
              ),
        ),
        'updateTour': _i1.MethodConnector(
          name: 'updateTour',
          params: {
            'tour': _i1.ParameterDescription(
              name: 'tour',
              type: _i1.getType<_i14.Tour>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tour'] as _i12.TourEndpoint).updateTour(
                session,
                params['tour'],
              ),
        ),
        'deleteTour': _i1.MethodConnector(
          name: 'deleteTour',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tour'] as _i12.TourEndpoint).deleteTour(
                session,
                params['id'],
              ),
        ),
        'seedTours': _i1.MethodConnector(
          name: 'seedTours',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tour'] as _i12.TourEndpoint).seedTours(session),
        ),
      },
    );
    connectors['wishlist'] = _i1.EndpointConnector(
      name: 'wishlist',
      endpoint: endpoints['wishlist']!,
      methodConnectors: {
        'getWishlist': _i1.MethodConnector(
          name: 'getWishlist',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['wishlist'] as _i13.WishlistEndpoint)
                  .getWishlist(session),
        ),
        'isInWishlist': _i1.MethodConnector(
          name: 'isInWishlist',
          params: {
            'tourId': _i1.ParameterDescription(
              name: 'tourId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['wishlist'] as _i13.WishlistEndpoint).isInWishlist(
                    session,
                    params['tourId'],
                  ),
        ),
        'addToWishlist': _i1.MethodConnector(
          name: 'addToWishlist',
          params: {
            'tourId': _i1.ParameterDescription(
              name: 'tourId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['wishlist'] as _i13.WishlistEndpoint)
                  .addToWishlist(
                    session,
                    params['tourId'],
                  ),
        ),
        'removeFromWishlist': _i1.MethodConnector(
          name: 'removeFromWishlist',
          params: {
            'tourId': _i1.ParameterDescription(
              name: 'tourId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['wishlist'] as _i13.WishlistEndpoint)
                  .removeFromWishlist(
                    session,
                    params['tourId'],
                  ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i19.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i20.Endpoints()
      ..initializeEndpoints(server);
  }
}
