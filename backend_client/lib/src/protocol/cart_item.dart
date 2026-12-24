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

abstract class CartItem implements _i1.SerializableModel {
  CartItem._({
    this.id,
    required this.userId,
    required this.tourId,
    required this.quantity,
    required this.createdAt,
  });

  factory CartItem({
    int? id,
    required String userId,
    required int tourId,
    required int quantity,
    required DateTime createdAt,
  }) = _CartItemImpl;

  factory CartItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return CartItem(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      tourId: jsonSerialization['tourId'] as int,
      quantity: jsonSerialization['quantity'] as int,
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

  int quantity;

  DateTime createdAt;

  /// Returns a shallow copy of this [CartItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CartItem copyWith({
    int? id,
    String? userId,
    int? tourId,
    int? quantity,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CartItem',
      if (id != null) 'id': id,
      'userId': userId,
      'tourId': tourId,
      'quantity': quantity,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CartItemImpl extends CartItem {
  _CartItemImpl({
    int? id,
    required String userId,
    required int tourId,
    required int quantity,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         tourId: tourId,
         quantity: quantity,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CartItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CartItem copyWith({
    Object? id = _Undefined,
    String? userId,
    int? tourId,
    int? quantity,
    DateTime? createdAt,
  }) {
    return CartItem(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      tourId: tourId ?? this.tourId,
      quantity: quantity ?? this.quantity,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
