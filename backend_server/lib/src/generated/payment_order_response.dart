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

abstract class PaymentOrderResponse
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  PaymentOrderResponse._({
    required this.keyId,
    required this.orderId,
    required this.amountPaise,
    required this.currency,
    required this.bookingId,
  });

  factory PaymentOrderResponse({
    required String keyId,
    required String orderId,
    required int amountPaise,
    required String currency,
    required int bookingId,
  }) = _PaymentOrderResponseImpl;

  factory PaymentOrderResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PaymentOrderResponse(
      keyId: jsonSerialization['keyId'] as String,
      orderId: jsonSerialization['orderId'] as String,
      amountPaise: jsonSerialization['amountPaise'] as int,
      currency: jsonSerialization['currency'] as String,
      bookingId: jsonSerialization['bookingId'] as int,
    );
  }

  String keyId;

  String orderId;

  int amountPaise;

  String currency;

  int bookingId;

  /// Returns a shallow copy of this [PaymentOrderResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PaymentOrderResponse copyWith({
    String? keyId,
    String? orderId,
    int? amountPaise,
    String? currency,
    int? bookingId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PaymentOrderResponse',
      'keyId': keyId,
      'orderId': orderId,
      'amountPaise': amountPaise,
      'currency': currency,
      'bookingId': bookingId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PaymentOrderResponse',
      'keyId': keyId,
      'orderId': orderId,
      'amountPaise': amountPaise,
      'currency': currency,
      'bookingId': bookingId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _PaymentOrderResponseImpl extends PaymentOrderResponse {
  _PaymentOrderResponseImpl({
    required String keyId,
    required String orderId,
    required int amountPaise,
    required String currency,
    required int bookingId,
  }) : super._(
         keyId: keyId,
         orderId: orderId,
         amountPaise: amountPaise,
         currency: currency,
         bookingId: bookingId,
       );

  /// Returns a shallow copy of this [PaymentOrderResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PaymentOrderResponse copyWith({
    String? keyId,
    String? orderId,
    int? amountPaise,
    String? currency,
    int? bookingId,
  }) {
    return PaymentOrderResponse(
      keyId: keyId ?? this.keyId,
      orderId: orderId ?? this.orderId,
      amountPaise: amountPaise ?? this.amountPaise,
      currency: currency ?? this.currency,
      bookingId: bookingId ?? this.bookingId,
    );
  }
}
