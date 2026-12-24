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

abstract class TourSlot
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = TourSlotTable();

  static const db = TourSlotRepository._();

  @override
  int? id;

  int tourId;

  DateTime date;

  int slots;

  bool active;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TourSlot',
      if (id != null) 'id': id,
      'tourId': tourId,
      'date': date.toJson(),
      'slots': slots,
      'active': active,
    };
  }

  static TourSlotInclude include() {
    return TourSlotInclude._();
  }

  static TourSlotIncludeList includeList({
    _i1.WhereExpressionBuilder<TourSlotTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TourSlotTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TourSlotTable>? orderByList,
    TourSlotInclude? include,
  }) {
    return TourSlotIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TourSlot.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(TourSlot.t),
      include: include,
    );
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

class TourSlotUpdateTable extends _i1.UpdateTable<TourSlotTable> {
  TourSlotUpdateTable(super.table);

  _i1.ColumnValue<int, int> tourId(int value) => _i1.ColumnValue(
    table.tourId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> date(DateTime value) => _i1.ColumnValue(
    table.date,
    value,
  );

  _i1.ColumnValue<int, int> slots(int value) => _i1.ColumnValue(
    table.slots,
    value,
  );

  _i1.ColumnValue<bool, bool> active(bool value) => _i1.ColumnValue(
    table.active,
    value,
  );
}

class TourSlotTable extends _i1.Table<int?> {
  TourSlotTable({super.tableRelation}) : super(tableName: 'tour_slots') {
    updateTable = TourSlotUpdateTable(this);
    tourId = _i1.ColumnInt(
      'tourId',
      this,
    );
    date = _i1.ColumnDateTime(
      'date',
      this,
    );
    slots = _i1.ColumnInt(
      'slots',
      this,
    );
    active = _i1.ColumnBool(
      'active',
      this,
    );
  }

  late final TourSlotUpdateTable updateTable;

  late final _i1.ColumnInt tourId;

  late final _i1.ColumnDateTime date;

  late final _i1.ColumnInt slots;

  late final _i1.ColumnBool active;

  @override
  List<_i1.Column> get columns => [
    id,
    tourId,
    date,
    slots,
    active,
  ];
}

class TourSlotInclude extends _i1.IncludeObject {
  TourSlotInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => TourSlot.t;
}

class TourSlotIncludeList extends _i1.IncludeList {
  TourSlotIncludeList._({
    _i1.WhereExpressionBuilder<TourSlotTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TourSlot.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => TourSlot.t;
}

class TourSlotRepository {
  const TourSlotRepository._();

  /// Returns a list of [TourSlot]s matching the given query parameters.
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
  Future<List<TourSlot>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TourSlotTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TourSlotTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TourSlotTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TourSlot>(
      where: where?.call(TourSlot.t),
      orderBy: orderBy?.call(TourSlot.t),
      orderByList: orderByList?.call(TourSlot.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [TourSlot] matching the given query parameters.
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
  Future<TourSlot?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TourSlotTable>? where,
    int? offset,
    _i1.OrderByBuilder<TourSlotTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TourSlotTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TourSlot>(
      where: where?.call(TourSlot.t),
      orderBy: orderBy?.call(TourSlot.t),
      orderByList: orderByList?.call(TourSlot.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TourSlot] by its [id] or null if no such row exists.
  Future<TourSlot?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TourSlot>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TourSlot]s in the list and returns the inserted rows.
  ///
  /// The returned [TourSlot]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<TourSlot>> insert(
    _i1.DatabaseSession session,
    List<TourSlot> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<TourSlot>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [TourSlot] and returns the inserted row.
  ///
  /// The returned [TourSlot] will have its `id` field set.
  Future<TourSlot> insertRow(
    _i1.DatabaseSession session,
    TourSlot row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<TourSlot>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [TourSlot]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<TourSlot>> update(
    _i1.DatabaseSession session,
    List<TourSlot> rows, {
    _i1.ColumnSelections<TourSlotTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<TourSlot>(
      rows,
      columns: columns?.call(TourSlot.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TourSlot]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TourSlot> updateRow(
    _i1.DatabaseSession session,
    TourSlot row, {
    _i1.ColumnSelections<TourSlotTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<TourSlot>(
      row,
      columns: columns?.call(TourSlot.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TourSlot] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TourSlot?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<TourSlotUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<TourSlot>(
      id,
      columnValues: columnValues(TourSlot.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TourSlot]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<TourSlot>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TourSlotUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TourSlotTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TourSlotTable>? orderBy,
    _i1.OrderByListBuilder<TourSlotTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<TourSlot>(
      columnValues: columnValues(TourSlot.t.updateTable),
      where: where(TourSlot.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TourSlot.t),
      orderByList: orderByList?.call(TourSlot.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [TourSlot]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<TourSlot>> delete(
    _i1.DatabaseSession session,
    List<TourSlot> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<TourSlot>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [TourSlot].
  Future<TourSlot> deleteRow(
    _i1.DatabaseSession session,
    TourSlot row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TourSlot>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<TourSlot>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TourSlotTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<TourSlot>(
      where: where(TourSlot.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TourSlotTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<TourSlot>(
      where: where?.call(TourSlot.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TourSlot] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TourSlotTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TourSlot>(
      where: where(TourSlot.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
