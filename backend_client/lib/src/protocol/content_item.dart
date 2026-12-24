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

abstract class ContentItem implements _i1.SerializableModel {
  ContentItem._({
    this.id,
    required this.title,
    this.subtitle,
    this.imageUrl,
    required this.type,
    required this.active,
    required this.createdAt,
  });

  factory ContentItem({
    int? id,
    required String title,
    String? subtitle,
    String? imageUrl,
    required String type,
    required bool active,
    required DateTime createdAt,
  }) = _ContentItemImpl;

  factory ContentItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContentItem(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      subtitle: jsonSerialization['subtitle'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      type: jsonSerialization['type'] as String,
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

  String title;

  String? subtitle;

  String? imageUrl;

  String type;

  bool active;

  DateTime createdAt;

  /// Returns a shallow copy of this [ContentItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ContentItem copyWith({
    int? id,
    String? title,
    String? subtitle,
    String? imageUrl,
    String? type,
    bool? active,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContentItem',
      if (id != null) 'id': id,
      'title': title,
      if (subtitle != null) 'subtitle': subtitle,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'type': type,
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

class _ContentItemImpl extends ContentItem {
  _ContentItemImpl({
    int? id,
    required String title,
    String? subtitle,
    String? imageUrl,
    required String type,
    required bool active,
    required DateTime createdAt,
  }) : super._(
         id: id,
         title: title,
         subtitle: subtitle,
         imageUrl: imageUrl,
         type: type,
         active: active,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ContentItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ContentItem copyWith({
    Object? id = _Undefined,
    String? title,
    Object? subtitle = _Undefined,
    Object? imageUrl = _Undefined,
    String? type,
    bool? active,
    DateTime? createdAt,
  }) {
    return ContentItem(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      subtitle: subtitle is String? ? subtitle : this.subtitle,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      type: type ?? this.type,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
