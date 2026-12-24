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

abstract class WishlistItem
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  WishlistItem._({
    this.id,
    required this.userId,
    required this.tourId,
    required this.createdAt,
  });

  factory WishlistItem({
    int? id,
    required String userId,
    required int tourId,
    required DateTime createdAt,
  }) = _WishlistItemImpl;

  factory WishlistItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return WishlistItem(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      tourId: jsonSerialization['tourId'] as int,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = WishlistItemTable();

  static const db = WishlistItemRepository._();

  @override
  int? id;

  String userId;

  int tourId;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [WishlistItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  WishlistItem copyWith({
    int? id,
    String? userId,
    int? tourId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WishlistItem',
      if (id != null) 'id': id,
      'userId': userId,
      'tourId': tourId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WishlistItem',
      if (id != null) 'id': id,
      'userId': userId,
      'tourId': tourId,
      'createdAt': createdAt.toJson(),
    };
  }

  static WishlistItemInclude include() {
    return WishlistItemInclude._();
  }

  static WishlistItemIncludeList includeList({
    _i1.WhereExpressionBuilder<WishlistItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WishlistItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WishlistItemTable>? orderByList,
    WishlistItemInclude? include,
  }) {
    return WishlistItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WishlistItem.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(WishlistItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WishlistItemImpl extends WishlistItem {
  _WishlistItemImpl({
    int? id,
    required String userId,
    required int tourId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         tourId: tourId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [WishlistItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  WishlistItem copyWith({
    Object? id = _Undefined,
    String? userId,
    int? tourId,
    DateTime? createdAt,
  }) {
    return WishlistItem(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      tourId: tourId ?? this.tourId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class WishlistItemUpdateTable extends _i1.UpdateTable<WishlistItemTable> {
  WishlistItemUpdateTable(super.table);

  _i1.ColumnValue<String, String> userId(String value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<int, int> tourId(int value) => _i1.ColumnValue(
    table.tourId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class WishlistItemTable extends _i1.Table<int?> {
  WishlistItemTable({super.tableRelation})
    : super(tableName: 'wishlist_items') {
    updateTable = WishlistItemUpdateTable(this);
    userId = _i1.ColumnString(
      'userId',
      this,
    );
    tourId = _i1.ColumnInt(
      'tourId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final WishlistItemUpdateTable updateTable;

  late final _i1.ColumnString userId;

  late final _i1.ColumnInt tourId;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    userId,
    tourId,
    createdAt,
  ];
}

class WishlistItemInclude extends _i1.IncludeObject {
  WishlistItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => WishlistItem.t;
}

class WishlistItemIncludeList extends _i1.IncludeList {
  WishlistItemIncludeList._({
    _i1.WhereExpressionBuilder<WishlistItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WishlistItem.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => WishlistItem.t;
}

class WishlistItemRepository {
  const WishlistItemRepository._();

  /// Returns a list of [WishlistItem]s matching the given query parameters.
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
  Future<List<WishlistItem>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<WishlistItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WishlistItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WishlistItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WishlistItem>(
      where: where?.call(WishlistItem.t),
      orderBy: orderBy?.call(WishlistItem.t),
      orderByList: orderByList?.call(WishlistItem.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [WishlistItem] matching the given query parameters.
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
  Future<WishlistItem?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<WishlistItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<WishlistItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WishlistItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WishlistItem>(
      where: where?.call(WishlistItem.t),
      orderBy: orderBy?.call(WishlistItem.t),
      orderByList: orderByList?.call(WishlistItem.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WishlistItem] by its [id] or null if no such row exists.
  Future<WishlistItem?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WishlistItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WishlistItem]s in the list and returns the inserted rows.
  ///
  /// The returned [WishlistItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<WishlistItem>> insert(
    _i1.DatabaseSession session,
    List<WishlistItem> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<WishlistItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [WishlistItem] and returns the inserted row.
  ///
  /// The returned [WishlistItem] will have its `id` field set.
  Future<WishlistItem> insertRow(
    _i1.DatabaseSession session,
    WishlistItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<WishlistItem>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [WishlistItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<WishlistItem>> update(
    _i1.DatabaseSession session,
    List<WishlistItem> rows, {
    _i1.ColumnSelections<WishlistItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<WishlistItem>(
      rows,
      columns: columns?.call(WishlistItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WishlistItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WishlistItem> updateRow(
    _i1.DatabaseSession session,
    WishlistItem row, {
    _i1.ColumnSelections<WishlistItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<WishlistItem>(
      row,
      columns: columns?.call(WishlistItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WishlistItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WishlistItem?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<WishlistItemUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<WishlistItem>(
      id,
      columnValues: columnValues(WishlistItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WishlistItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<WishlistItem>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<WishlistItemUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<WishlistItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WishlistItemTable>? orderBy,
    _i1.OrderByListBuilder<WishlistItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<WishlistItem>(
      columnValues: columnValues(WishlistItem.t.updateTable),
      where: where(WishlistItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WishlistItem.t),
      orderByList: orderByList?.call(WishlistItem.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [WishlistItem]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<WishlistItem>> delete(
    _i1.DatabaseSession session,
    List<WishlistItem> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<WishlistItem>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [WishlistItem].
  Future<WishlistItem> deleteRow(
    _i1.DatabaseSession session,
    WishlistItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WishlistItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<WishlistItem>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<WishlistItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<WishlistItem>(
      where: where(WishlistItem.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<WishlistItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<WishlistItem>(
      where: where?.call(WishlistItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WishlistItem] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<WishlistItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WishlistItem>(
      where: where(WishlistItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
