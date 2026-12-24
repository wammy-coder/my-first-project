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

abstract class RefundRequest implements _i1.SerializableModel {
  RefundRequest._({
    this.id,
    required this.bookingId,
    required this.userId,
    required this.amount,
    required this.status,
    this.reason,
    this.gatewayRefundId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RefundRequest({
    int? id,
    required int bookingId,
    required String userId,
    required double amount,
    required String status,
    String? reason,
    String? gatewayRefundId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RefundRequestImpl;

  factory RefundRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RefundRequest(
      id: jsonSerialization['id'] as int?,
      bookingId: jsonSerialization['bookingId'] as int,
      userId: jsonSerialization['userId'] as String,
      amount: (jsonSerialization['amount'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      reason: jsonSerialization['reason'] as String?,
      gatewayRefundId: jsonSerialization['gatewayRefundId'] as String?,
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

  int bookingId;

  String userId;

  double amount;

  String status;

  String? reason;

  String? gatewayRefundId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RefundRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RefundRequest copyWith({
    int? id,
    int? bookingId,
    String? userId,
    double? amount,
    String? status,
    String? reason,
    String? gatewayRefundId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RefundRequest',
      if (id != null) 'id': id,
      'bookingId': bookingId,
      'userId': userId,
      'amount': amount,
      'status': status,
      if (reason != null) 'reason': reason,
      if (gatewayRefundId != null) 'gatewayRefundId': gatewayRefundId,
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

class _RefundRequestImpl extends RefundRequest {
  _RefundRequestImpl({
    int? id,
    required int bookingId,
    required String userId,
    required double amount,
    required String status,
    String? reason,
    String? gatewayRefundId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         bookingId: bookingId,
         userId: userId,
         amount: amount,
         status: status,
         reason: reason,
         gatewayRefundId: gatewayRefundId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RefundRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RefundRequest copyWith({
    Object? id = _Undefined,
    int? bookingId,
    String? userId,
    double? amount,
    String? status,
    Object? reason = _Undefined,
    Object? gatewayRefundId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RefundRequest(
      id: id is int? ? id : this.id,
      bookingId: bookingId ?? this.bookingId,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      reason: reason is String? ? reason : this.reason,
      gatewayRefundId: gatewayRefundId is String?
          ? gatewayRefundId
          : this.gatewayRefundId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
