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

abstract class Category implements _i1.SerializableModel {
  Category._({
    this.id,
    required this.name,
    this.imageUrl,
    this.description,
    required this.active,
  });

  factory Category({
    int? id,
    required String name,
    String? imageUrl,
    String? description,
    required bool active,
  }) = _CategoryImpl;

  factory Category.fromJson(Map<String, dynamic> jsonSerialization) {
    return Category(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      description: jsonSerialization['description'] as String?,
      active: _i1.BoolJsonExtension.fromJson(jsonSerialization['active']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String? imageUrl;

  String? description;

  bool active;

  /// Returns a shallow copy of this [Category]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Category copyWith({
    int? id,
    String? name,
    String? imageUrl,
    String? description,
    bool? active,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Category',
      if (id != null) 'id': id,
      'name': name,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (description != null) 'description': description,
      'active': active,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CategoryImpl extends Category {
  _CategoryImpl({
    int? id,
    required String name,
    String? imageUrl,
    String? description,
    required bool active,
  }) : super._(
         id: id,
         name: name,
         imageUrl: imageUrl,
         description: description,
         active: active,
       );

  /// Returns a shallow copy of this [Category]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Category copyWith({
    Object? id = _Undefined,
    String? name,
    Object? imageUrl = _Undefined,
    Object? description = _Undefined,
    bool? active,
  }) {
    return Category(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      description: description is String? ? description : this.description,
      active: active ?? this.active,
    );
  }
}
