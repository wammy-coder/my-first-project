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

abstract class Vendor implements _i1.SerializableModel {
  Vendor._({
    this.id,
    required this.name,
    required this.type,
    required this.contactName,
    required this.phone,
    this.email,
    required this.commissionPercent,
    required this.active,
    required this.createdAt,
  });

  factory Vendor({
    int? id,
    required String name,
    required String type,
    required String contactName,
    required String phone,
    String? email,
    required double commissionPercent,
    required bool active,
    required DateTime createdAt,
  }) = _VendorImpl;

  factory Vendor.fromJson(Map<String, dynamic> jsonSerialization) {
    return Vendor(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      type: jsonSerialization['type'] as String,
      contactName: jsonSerialization['contactName'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String?,
      commissionPercent: (jsonSerialization['commissionPercent'] as num)
          .toDouble(),
      active: _i1.BoolJsonExtension.fromJson(jsonSerialization['active']),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String type;

  String contactName;

  String phone;

  String? email;

  double commissionPercent;

  bool active;

  DateTime createdAt;

  /// Returns a shallow copy of this [Vendor]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Vendor copyWith({
    int? id,
    String? name,
    String? type,
    String? contactName,
    String? phone,
    String? email,
    double? commissionPercent,
    bool? active,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Vendor',
      if (id != null) 'id': id,
      'name': name,
      'type': type,
      'contactName': contactName,
      'phone': phone,
      if (email != null) 'email': email,
      'commissionPercent': commissionPercent,
      'active': active,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VendorImpl extends Vendor {
  _VendorImpl({
    int? id,
    required String name,
    required String type,
    required String contactName,
    required String phone,
    String? email,
    required double commissionPercent,
    required bool active,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         type: type,
         contactName: contactName,
         phone: phone,
         email: email,
         commissionPercent: commissionPercent,
         active: active,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Vendor]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Vendor copyWith({
    Object? id = _Undefined,
    String? name,
    String? type,
    String? contactName,
    String? phone,
    Object? email = _Undefined,
    double? commissionPercent,
    bool? active,
    DateTime? createdAt,
  }) {
    return Vendor(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      contactName: contactName ?? this.contactName,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      commissionPercent: commissionPercent ?? this.commissionPercent,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
