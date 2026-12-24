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

abstract class Tour implements _i1.SerializableModel {
  Tour._({
    this.id,
    required this.title,
    required this.location,
    required this.description,
    required this.price,
    this.imageUrl,
    required this.category,
    required this.duration,
    required this.available,
  });

  factory Tour({
    int? id,
    required String title,
    required String location,
    required String description,
    required double price,
    String? imageUrl,
    required String category,
    required String duration,
    required bool available,
  }) = _TourImpl;

  factory Tour.fromJson(Map<String, dynamic> jsonSerialization) {
    return Tour(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      location: jsonSerialization['location'] as String,
      description: jsonSerialization['description'] as String,
      price: (jsonSerialization['price'] as num).toDouble(),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      category: jsonSerialization['category'] as String,
      duration: jsonSerialization['duration'] as String,
      available: _i1.BoolJsonExtension.fromJson(jsonSerialization['available']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String location;

  String description;

  double price;

  String? imageUrl;

  String category;

  String duration;

  bool available;

  /// Returns a shallow copy of this [Tour]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Tour copyWith({
    int? id,
    String? title,
    String? location,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
    String? duration,
    bool? available,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Tour',
      if (id != null) 'id': id,
      'title': title,
      'location': location,
      'description': description,
      'price': price,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'category': category,
      'duration': duration,
      'available': available,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TourImpl extends Tour {
  _TourImpl({
    int? id,
    required String title,
    required String location,
    required String description,
    required double price,
    String? imageUrl,
    required String category,
    required String duration,
    required bool available,
  }) : super._(
         id: id,
         title: title,
         location: location,
         description: description,
         price: price,
         imageUrl: imageUrl,
         category: category,
         duration: duration,
         available: available,
       );

  /// Returns a shallow copy of this [Tour]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Tour copyWith({
    Object? id = _Undefined,
    String? title,
    String? location,
    String? description,
    double? price,
    Object? imageUrl = _Undefined,
    String? category,
    String? duration,
    bool? available,
  }) {
    return Tour(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      location: location ?? this.location,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      category: category ?? this.category,
      duration: duration ?? this.duration,
      available: available ?? this.available,
    );
  }
}
