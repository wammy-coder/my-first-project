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
import 'booking.dart' as _i2;
import 'cart_item.dart' as _i3;
import 'category.dart' as _i4;
import 'content_item.dart' as _i5;
import 'greetings/greeting.dart' as _i6;
import 'notification.dart' as _i7;
import 'payment_order_response.dart' as _i8;
import 'payment_transaction.dart' as _i9;
import 'refund_request.dart' as _i10;
import 'review.dart' as _i11;
import 'tour.dart' as _i12;
import 'tour_slot.dart' as _i13;
import 'user_profile.dart' as _i14;
import 'vendor.dart' as _i15;
import 'wishlist_item.dart' as _i16;
import 'package:tourvia_backend_client/src/protocol/user_profile.dart' as _i17;
import 'package:tourvia_backend_client/src/protocol/booking.dart' as _i18;
import 'package:tourvia_backend_client/src/protocol/tour.dart' as _i19;
import 'package:tourvia_backend_client/src/protocol/tour_slot.dart' as _i20;
import 'package:tourvia_backend_client/src/protocol/category.dart' as _i21;
import 'package:tourvia_backend_client/src/protocol/refund_request.dart'
    as _i22;
import 'package:tourvia_backend_client/src/protocol/vendor.dart' as _i23;
import 'package:tourvia_backend_client/src/protocol/content_item.dart' as _i24;
import 'package:tourvia_backend_client/src/protocol/review.dart' as _i25;
import 'package:tourvia_backend_client/src/protocol/cart_item.dart' as _i26;
import 'package:tourvia_backend_client/src/protocol/notification.dart' as _i27;
import 'package:tourvia_backend_client/src/protocol/wishlist_item.dart' as _i28;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i29;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i30;
export 'booking.dart';
export 'cart_item.dart';
export 'category.dart';
export 'content_item.dart';
export 'greetings/greeting.dart';
export 'notification.dart';
export 'payment_order_response.dart';
export 'payment_transaction.dart';
export 'refund_request.dart';
export 'review.dart';
export 'tour.dart';
export 'tour_slot.dart';
export 'user_profile.dart';
export 'vendor.dart';
export 'wishlist_item.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.Booking) {
      return _i2.Booking.fromJson(data) as T;
    }
    if (t == _i3.CartItem) {
      return _i3.CartItem.fromJson(data) as T;
    }
    if (t == _i4.Category) {
      return _i4.Category.fromJson(data) as T;
    }
    if (t == _i5.ContentItem) {
      return _i5.ContentItem.fromJson(data) as T;
    }
    if (t == _i6.Greeting) {
      return _i6.Greeting.fromJson(data) as T;
    }
    if (t == _i7.Notification) {
      return _i7.Notification.fromJson(data) as T;
    }
    if (t == _i8.PaymentOrderResponse) {
      return _i8.PaymentOrderResponse.fromJson(data) as T;
    }
    if (t == _i9.PaymentTransaction) {
      return _i9.PaymentTransaction.fromJson(data) as T;
    }
    if (t == _i10.RefundRequest) {
      return _i10.RefundRequest.fromJson(data) as T;
    }
    if (t == _i11.Review) {
      return _i11.Review.fromJson(data) as T;
    }
    if (t == _i12.Tour) {
      return _i12.Tour.fromJson(data) as T;
    }
    if (t == _i13.TourSlot) {
      return _i13.TourSlot.fromJson(data) as T;
    }
    if (t == _i14.UserProfile) {
      return _i14.UserProfile.fromJson(data) as T;
    }
    if (t == _i15.Vendor) {
      return _i15.Vendor.fromJson(data) as T;
    }
    if (t == _i16.WishlistItem) {
      return _i16.WishlistItem.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Booking?>()) {
      return (data != null ? _i2.Booking.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.CartItem?>()) {
      return (data != null ? _i3.CartItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Category?>()) {
      return (data != null ? _i4.Category.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.ContentItem?>()) {
      return (data != null ? _i5.ContentItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Greeting?>()) {
      return (data != null ? _i6.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.Notification?>()) {
      return (data != null ? _i7.Notification.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.PaymentOrderResponse?>()) {
      return (data != null ? _i8.PaymentOrderResponse.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i9.PaymentTransaction?>()) {
      return (data != null ? _i9.PaymentTransaction.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.RefundRequest?>()) {
      return (data != null ? _i10.RefundRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.Review?>()) {
      return (data != null ? _i11.Review.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.Tour?>()) {
      return (data != null ? _i12.Tour.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.TourSlot?>()) {
      return (data != null ? _i13.TourSlot.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.UserProfile?>()) {
      return (data != null ? _i14.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Vendor?>()) {
      return (data != null ? _i15.Vendor.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.WishlistItem?>()) {
      return (data != null ? _i16.WishlistItem.fromJson(data) : null) as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_i17.UserProfile>) {
      return (data as List)
              .map((e) => deserialize<_i17.UserProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_i18.Booking>) {
      return (data as List).map((e) => deserialize<_i18.Booking>(e)).toList()
          as T;
    }
    if (t == List<_i19.Tour>) {
      return (data as List).map((e) => deserialize<_i19.Tour>(e)).toList() as T;
    }
    if (t == List<_i20.TourSlot>) {
      return (data as List).map((e) => deserialize<_i20.TourSlot>(e)).toList()
          as T;
    }
    if (t == List<_i21.Category>) {
      return (data as List).map((e) => deserialize<_i21.Category>(e)).toList()
          as T;
    }
    if (t == List<_i22.RefundRequest>) {
      return (data as List)
              .map((e) => deserialize<_i22.RefundRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_i23.Vendor>) {
      return (data as List).map((e) => deserialize<_i23.Vendor>(e)).toList()
          as T;
    }
    if (t == List<_i24.ContentItem>) {
      return (data as List)
              .map((e) => deserialize<_i24.ContentItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i25.Review>) {
      return (data as List).map((e) => deserialize<_i25.Review>(e)).toList()
          as T;
    }
    if (t == List<_i26.CartItem>) {
      return (data as List).map((e) => deserialize<_i26.CartItem>(e)).toList()
          as T;
    }
    if (t == List<_i27.Notification>) {
      return (data as List)
              .map((e) => deserialize<_i27.Notification>(e))
              .toList()
          as T;
    }
    if (t == List<_i28.WishlistItem>) {
      return (data as List)
              .map((e) => deserialize<_i28.WishlistItem>(e))
              .toList()
          as T;
    }
    try {
      return _i29.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i30.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.Booking => 'Booking',
      _i3.CartItem => 'CartItem',
      _i4.Category => 'Category',
      _i5.ContentItem => 'ContentItem',
      _i6.Greeting => 'Greeting',
      _i7.Notification => 'Notification',
      _i8.PaymentOrderResponse => 'PaymentOrderResponse',
      _i9.PaymentTransaction => 'PaymentTransaction',
      _i10.RefundRequest => 'RefundRequest',
      _i11.Review => 'Review',
      _i12.Tour => 'Tour',
      _i13.TourSlot => 'TourSlot',
      _i14.UserProfile => 'UserProfile',
      _i15.Vendor => 'Vendor',
      _i16.WishlistItem => 'WishlistItem',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'tourvia_backend.',
        '',
      );
    }

    switch (data) {
      case _i2.Booking():
        return 'Booking';
      case _i3.CartItem():
        return 'CartItem';
      case _i4.Category():
        return 'Category';
      case _i5.ContentItem():
        return 'ContentItem';
      case _i6.Greeting():
        return 'Greeting';
      case _i7.Notification():
        return 'Notification';
      case _i8.PaymentOrderResponse():
        return 'PaymentOrderResponse';
      case _i9.PaymentTransaction():
        return 'PaymentTransaction';
      case _i10.RefundRequest():
        return 'RefundRequest';
      case _i11.Review():
        return 'Review';
      case _i12.Tour():
        return 'Tour';
      case _i13.TourSlot():
        return 'TourSlot';
      case _i14.UserProfile():
        return 'UserProfile';
      case _i15.Vendor():
        return 'Vendor';
      case _i16.WishlistItem():
        return 'WishlistItem';
    }
    className = _i29.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i30.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Booking') {
      return deserialize<_i2.Booking>(data['data']);
    }
    if (dataClassName == 'CartItem') {
      return deserialize<_i3.CartItem>(data['data']);
    }
    if (dataClassName == 'Category') {
      return deserialize<_i4.Category>(data['data']);
    }
    if (dataClassName == 'ContentItem') {
      return deserialize<_i5.ContentItem>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i6.Greeting>(data['data']);
    }
    if (dataClassName == 'Notification') {
      return deserialize<_i7.Notification>(data['data']);
    }
    if (dataClassName == 'PaymentOrderResponse') {
      return deserialize<_i8.PaymentOrderResponse>(data['data']);
    }
    if (dataClassName == 'PaymentTransaction') {
      return deserialize<_i9.PaymentTransaction>(data['data']);
    }
    if (dataClassName == 'RefundRequest') {
      return deserialize<_i10.RefundRequest>(data['data']);
    }
    if (dataClassName == 'Review') {
      return deserialize<_i11.Review>(data['data']);
    }
    if (dataClassName == 'Tour') {
      return deserialize<_i12.Tour>(data['data']);
    }
    if (dataClassName == 'TourSlot') {
      return deserialize<_i13.TourSlot>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_i14.UserProfile>(data['data']);
    }
    if (dataClassName == 'Vendor') {
      return deserialize<_i15.Vendor>(data['data']);
    }
    if (dataClassName == 'WishlistItem') {
      return deserialize<_i16.WishlistItem>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i29.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i30.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i29.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i30.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
