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

abstract class TourSlot implements _i1.SerializableModel {
  TourSlot._({
    this.id,
    required this.tourId,
    required this.date,
    required this.slots,
    required this.active,
  });

  factory TourSlot({
    int? id,
    required int tourId,
    required DateTime date,
    required int slots,
    required bool active,
  }) = _TourSlotImpl;

  factory TourSlot.fromJson(Map<String, dynamic> jsonSerialization) {
    return TourSlot(
      id: jsonSerialization['id'] as int?,
      tourId: jsonSerialization['tourId'] as int,
      date: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      slots: jsonSerialization['slots'] as int,
      active: _i1.BoolJsonExtension.fromJson(jsonSerialization['active']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int tourId;

  DateTime date;

  int slots;

  bool active;

  /// Returns a shallow copy of this [TourSlot]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  TourSlot copyWith({
    int? id,
    int? tourId,
    DateTime? date,
    int? slots,
    bool? active,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TourSlot',
      if (id != null) 'id': id,
      'tourId': tourId,
      'date': date.toJson(),
      'slots': slots,
      'active': active,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TourSlotImpl extends TourSlot {
  _TourSlotImpl({
    int? id,
    required int tourId,
    required DateTime date,
    required int slots,
    required bool active,
  }) : super._(
         id: id,
         tourId: tourId,
         date: date,
         slots: slots,
         active: active,
       );

  /// Returns a shallow copy of this [TourSlot]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  TourSlot copyWith({
    Object? id = _Undefined,
    int? tourId,
    DateTime? date,
    int? slots,
    bool? active,
  }) {
    return TourSlot(
      id: id is int? ? id : this.id,
      tourId: tourId ?? this.tourId,
      date: date ?? this.date,
      slots: slots ?? this.slots,
      active: active ?? this.active,
    );
  }
}
