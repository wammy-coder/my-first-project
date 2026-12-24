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

abstract class Tour implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = TourTable();

  static const db = TourRepository._();

  @override
  int? id;

  String title;

  String location;

  String description;

  double price;

  String? imageUrl;

  String category;

  String duration;

  bool available;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static TourInclude include() {
    return TourInclude._();
  }

  static TourIncludeList includeList({
    _i1.WhereExpressionBuilder<TourTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TourTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TourTable>? orderByList,
    TourInclude? include,
  }) {
    return TourIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Tour.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Tour.t),
      include: include,
    );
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

class TourUpdateTable extends _i1.UpdateTable<TourTable> {
  TourUpdateTable(super.table);

  _i1.ColumnValue<String, String> title(String value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> location(String value) => _i1.ColumnValue(
    table.location,
    value,
  );

  _i1.ColumnValue<String, String> description(String value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<double, double> price(double value) => _i1.ColumnValue(
    table.price,
    value,
  );

  _i1.ColumnValue<String, String> imageUrl(String? value) => _i1.ColumnValue(
    table.imageUrl,
    value,
  );

  _i1.ColumnValue<String, String> category(String value) => _i1.ColumnValue(
    table.category,
    value,
  );

  _i1.ColumnValue<String, String> duration(String value) => _i1.ColumnValue(
    table.duration,
    value,
  );

  _i1.ColumnValue<bool, bool> available(bool value) => _i1.ColumnValue(
    table.available,
    value,
  );
}

class TourTable extends _i1.Table<int?> {
  TourTable({super.tableRelation}) : super(tableName: 'tours') {
    updateTable = TourUpdateTable(this);
    title = _i1.ColumnString(
      'title',
      this,
    );
    location = _i1.ColumnString(
      'location',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    price = _i1.ColumnDouble(
      'price',
      this,
    );
    imageUrl = _i1.ColumnString(
      'imageUrl',
      this,
    );
    category = _i1.ColumnString(
      'category',
      this,
    );
    duration = _i1.ColumnString(
      'duration',
      this,
    );
    available = _i1.ColumnBool(
      'available',
      this,
    );
  }

  late final TourUpdateTable updateTable;

  late final _i1.ColumnString title;

  late final _i1.ColumnString location;

  late final _i1.ColumnString description;

  late final _i1.ColumnDouble price;

  late final _i1.ColumnString imageUrl;

  late final _i1.ColumnString category;

  late final _i1.ColumnString duration;

  late final _i1.ColumnBool available;

  @override
  List<_i1.Column> get columns => [
    id,
    title,
    location,
    description,
    price,
    imageUrl,
    category,
    duration,
    available,
  ];
}

class TourInclude extends _i1.IncludeObject {
  TourInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Tour.t;
}

class TourIncludeList extends _i1.IncludeList {
  TourIncludeList._({
    _i1.WhereExpressionBuilder<TourTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Tour.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Tour.t;
}

class TourRepository {
  const TourRepository._();

  /// Returns a list of [Tour]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Tour>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TourTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TourTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TourTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Tour>(
      where: where?.call(Tour.t),
      orderBy: orderBy?.call(Tour.t),
      orderByList: orderByList?.call(Tour.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Tour] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Tour?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TourTable>? where,
    int? offset,
    _i1.OrderByBuilder<TourTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TourTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Tour>(
      where: where?.call(Tour.t),
      orderBy: orderBy?.call(Tour.t),
      orderByList: orderByList?.call(Tour.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Tour] by its [id] or null if no such row exists.
  Future<Tour?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Tour>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Tour]s in the list and returns the inserted rows.
  ///
  /// The returned [Tour]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Tour>> insert(
    _i1.DatabaseSession session,
    List<Tour> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Tour>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Tour] and returns the inserted row.
  ///
  /// The returned [Tour] will have its `id` field set.
  Future<Tour> insertRow(
    _i1.DatabaseSession session,
    Tour row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Tour>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Tour]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Tour>> update(
    _i1.DatabaseSession session,
    List<Tour> rows, {
    _i1.ColumnSelections<TourTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Tour>(
      rows,
      columns: columns?.call(Tour.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Tour]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Tour> updateRow(
    _i1.DatabaseSession session,
    Tour row, {
    _i1.ColumnSelections<TourTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Tour>(
      row,
      columns: columns?.call(Tour.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Tour] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Tour?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<TourUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Tour>(
      id,
      columnValues: columnValues(Tour.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Tour]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Tour>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TourUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TourTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TourTable>? orderBy,
    _i1.OrderByListBuilder<TourTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Tour>(
      columnValues: columnValues(Tour.t.updateTable),
      where: where(Tour.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Tour.t),
      orderByList: orderByList?.call(Tour.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Tour]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Tour>> delete(
    _i1.DatabaseSession session,
    List<Tour> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Tour>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Tour].
  Future<Tour> deleteRow(
    _i1.DatabaseSession session,
    Tour row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Tour>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Tour>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TourTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Tour>(
      where: where(Tour.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TourTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Tour>(
      where: where?.call(Tour.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Tour] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TourTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Tour>(
      where: where(Tour.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
