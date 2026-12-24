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

abstract class Booking implements _i1.SerializableModel {
  Booking._({
    this.id,
    required this.userId,
    required this.tourId,
    required this.tourTitle,
    required this.location,
    required this.travellerName,
    required this.mobile,
    required this.bookingDate,
    required this.quantity,
    required this.totalAmount,
    required this.status,
    required this.paymentStatus,
    required this.createdAt,
  });

  factory Booking({
    int? id,
    required String userId,
    required int tourId,
    required String tourTitle,
    required String location,
    required String travellerName,
    required String mobile,
    required DateTime bookingDate,
    required int quantity,
    required double totalAmount,
    required String status,
    required String paymentStatus,
    required DateTime createdAt,
  }) = _BookingImpl;

  factory Booking.fromJson(Map<String, dynamic> jsonSerialization) {
    return Booking(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      tourId: jsonSerialization['tourId'] as int,
      tourTitle: jsonSerialization['tourTitle'] as String,
      location: jsonSerialization['location'] as String,
      travellerName: jsonSerialization['travellerName'] as String,
      mobile: jsonSerialization['mobile'] as String,
      bookingDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['bookingDate'],
      ),
      quantity: jsonSerialization['quantity'] as int,
      totalAmount: (jsonSerialization['totalAmount'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      paymentStatus: jsonSerialization['paymentStatus'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userId;

  int tourId;

  String tourTitle;

  String location;

  String travellerName;

  String mobile;

  DateTime bookingDate;

  int quantity;

  double totalAmount;

  String status;

  String paymentStatus;

  DateTime createdAt;

  /// Returns a shallow copy of this [Booking]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Booking copyWith({
    int? id,
    String? userId,
    int? tourId,
    String? tourTitle,
    String? location,
    String? travellerName,
    String? mobile,
    DateTime? bookingDate,
    int? quantity,
    double? totalAmount,
    String? status,
    String? paymentStatus,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Booking',
      if (id != null) 'id': id,
      'userId': userId,
      'tourId': tourId,
      'tourTitle': tourTitle,
      'location': location,
      'travellerName': travellerName,
      'mobile': mobile,
      'bookingDate': bookingDate.toJson(),
      'quantity': quantity,
      'totalAmount': totalAmount,
      'status': status,
      'paymentStatus': paymentStatus,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BookingImpl extends Booking {
  _BookingImpl({
    int? id,
    required String userId,
    required int tourId,
    required String tourTitle,
    required String location,
    required String travellerName,
    required String mobile,
    required DateTime bookingDate,
    required int quantity,
    required double totalAmount,
    required String status,
    required String paymentStatus,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         tourId: tourId,
         tourTitle: tourTitle,
         location: location,
         travellerName: travellerName,
         mobile: mobile,
         bookingDate: bookingDate,
         quantity: quantity,
         totalAmount: totalAmount,
         status: status,
         paymentStatus: paymentStatus,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Booking]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Booking copyWith({
    Object? id = _Undefined,
    String? userId,
    int? tourId,
    String? tourTitle,
    String? location,
    String? travellerName,
    String? mobile,
    DateTime? bookingDate,
    int? quantity,
    double? totalAmount,
    String? status,
    String? paymentStatus,
    DateTime? createdAt,
  }) {
    return Booking(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      tourId: tourId ?? this.tourId,
      tourTitle: tourTitle ?? this.tourTitle,
      location: location ?? this.location,
      travellerName: travellerName ?? this.travellerName,
      mobile: mobile ?? this.mobile,
      bookingDate: bookingDate ?? this.bookingDate,
      quantity: quantity ?? this.quantity,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
