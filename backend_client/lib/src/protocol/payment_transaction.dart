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

abstract class PaymentTransaction implements _i1.SerializableModel {
  PaymentTransaction._({
    this.id,
    required this.userId,
    required this.bookingId,
    required this.provider,
    required this.providerOrderId,
    this.providerPaymentId,
    this.providerSignature,
    required this.amountPaise,
    required this.currency,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PaymentTransaction({
    int? id,
    required String userId,
    required int bookingId,
    required String provider,
    required String providerOrderId,
    String? providerPaymentId,
    String? providerSignature,
    required int amountPaise,
    required String currency,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PaymentTransactionImpl;

  factory PaymentTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return PaymentTransaction(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      bookingId: jsonSerialization['bookingId'] as int,
      provider: jsonSerialization['provider'] as String,
      providerOrderId: jsonSerialization['providerOrderId'] as String,
      providerPaymentId: jsonSerialization['providerPaymentId'] as String?,
      providerSignature: jsonSerialization['providerSignature'] as String?,
      amountPaise: jsonSerialization['amountPaise'] as int,
      currency: jsonSerialization['currency'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userId;

  int bookingId;

  String provider;

  String providerOrderId;

  String? providerPaymentId;

  String? providerSignature;

  int amountPaise;

  String currency;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [PaymentTransaction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PaymentTransaction copyWith({
    int? id,
    String? userId,
    int? bookingId,
    String? provider,
    String? providerOrderId,
    String? providerPaymentId,
    String? providerSignature,
    int? amountPaise,
    String? currency,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PaymentTransaction',
      if (id != null) 'id': id,
      'userId': userId,
      'bookingId': bookingId,
      'provider': provider,
      'providerOrderId': providerOrderId,
      if (providerPaymentId != null) 'providerPaymentId': providerPaymentId,
      if (providerSignature != null) 'providerSignature': providerSignature,
      'amountPaise': amountPaise,
      'currency': currency,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PaymentTransactionImpl extends PaymentTransaction {
  _PaymentTransactionImpl({
    int? id,
    required String userId,
    required int bookingId,
    required String provider,
    required String providerOrderId,
    String? providerPaymentId,
    String? providerSignature,
    required int amountPaise,
    required String currency,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         bookingId: bookingId,
         provider: provider,
         providerOrderId: providerOrderId,
         providerPaymentId: providerPaymentId,
         providerSignature: providerSignature,
         amountPaise: amountPaise,
         currency: currency,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PaymentTransaction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PaymentTransaction copyWith({
    Object? id = _Undefined,
    String? userId,
    int? bookingId,
    String? provider,
    String? providerOrderId,
    Object? providerPaymentId = _Undefined,
    Object? providerSignature = _Undefined,
    int? amountPaise,
    String? currency,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PaymentTransaction(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      bookingId: bookingId ?? this.bookingId,
      provider: provider ?? this.provider,
      providerOrderId: providerOrderId ?? this.providerOrderId,
      providerPaymentId: providerPaymentId is String?
          ? providerPaymentId
          : this.providerPaymentId,
      providerSignature: providerSignature is String?
          ? providerSignature
          : this.providerSignature,
      amountPaise: amountPaise ?? this.amountPaise,
      currency: currency ?? this.currency,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
