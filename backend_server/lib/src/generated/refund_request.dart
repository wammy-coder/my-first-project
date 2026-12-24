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

abstract class RefundRequest
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RefundRequest._({
    this.id,
    required this.bookingId,
    required this.userId,
    required this.amount,
    required this.status,
    this.reason,
    this.gatewayRefundId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RefundRequest({
    int? id,
    required int bookingId,
    required String userId,
    required double amount,
    required String status,
    String? reason,
    String? gatewayRefundId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RefundRequestImpl;

  factory RefundRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RefundRequest(
      id: jsonSerialization['id'] as int?,
      bookingId: jsonSerialization['bookingId'] as int,
      userId: jsonSerialization['userId'] as String,
      amount: (jsonSerialization['amount'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      reason: jsonSerialization['reason'] as String?,
      gatewayRefundId: jsonSerialization['gatewayRefundId'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = RefundRequestTable();

  static const db = RefundRequestRepository._();

  @override
  int? id;

  int bookingId;

  String userId;

  double amount;

  String status;

  String? reason;

  String? gatewayRefundId;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RefundRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RefundRequest copyWith({
    int? id,
    int? bookingId,
    String? userId,
    double? amount,
    String? status,
    String? reason,
    String? gatewayRefundId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RefundRequest',
      if (id != null) 'id': id,
      'bookingId': bookingId,
      'userId': userId,
      'amount': amount,
      'status': status,
      if (reason != null) 'reason': reason,
      if (gatewayRefundId != null) 'gatewayRefundId': gatewayRefundId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RefundRequest',
      if (id != null) 'id': id,
      'bookingId': bookingId,
      'userId': userId,
      'amount': amount,
      'status': status,
      if (reason != null) 'reason': reason,
      if (gatewayRefundId != null) 'gatewayRefundId': gatewayRefundId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RefundRequestInclude include() {
    return RefundRequestInclude._();
  }

  static RefundRequestIncludeList includeList({
    _i1.WhereExpressionBuilder<RefundRequestTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RefundRequestTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RefundRequestTable>? orderByList,
    RefundRequestInclude? include,
  }) {
    return RefundRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RefundRequest.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RefundRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RefundRequestImpl extends RefundRequest {
  _RefundRequestImpl({
    int? id,
    required int bookingId,
    required String userId,
    required double amount,
    required String status,
    String? reason,
    String? gatewayRefundId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         bookingId: bookingId,
         userId: userId,
         amount: amount,
         status: status,
         reason: reason,
         gatewayRefundId: gatewayRefundId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RefundRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RefundRequest copyWith({
    Object? id = _Undefined,
    int? bookingId,
    String? userId,
    double? amount,
    String? status,
    Object? reason = _Undefined,
    Object? gatewayRefundId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RefundRequest(
      id: id is int? ? id : this.id,
      bookingId: bookingId ?? this.bookingId,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      reason: reason is String? ? reason : this.reason,
      gatewayRefundId: gatewayRefundId is String?
          ? gatewayRefundId
          : this.gatewayRefundId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RefundRequestUpdateTable extends _i1.UpdateTable<RefundRequestTable> {
  RefundRequestUpdateTable(super.table);

  _i1.ColumnValue<int, int> bookingId(int value) => _i1.ColumnValue(
    table.bookingId,
    value,
  );

  _i1.ColumnValue<String, String> userId(String value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<double, double> amount(double value) => _i1.ColumnValue(
    table.amount,
    value,
  );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<String, String> reason(String? value) => _i1.ColumnValue(
    table.reason,
    value,
  );

  _i1.ColumnValue<String, String> gatewayRefundId(String? value) =>
      _i1.ColumnValue(
        table.gatewayRefundId,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class RefundRequestTable extends _i1.Table<int?> {
  RefundRequestTable({super.tableRelation})
    : super(tableName: 'refund_requests') {
    updateTable = RefundRequestUpdateTable(this);
    bookingId = _i1.ColumnInt(
      'bookingId',
      this,
    );
    userId = _i1.ColumnString(
      'userId',
      this,
    );
    amount = _i1.ColumnDouble(
      'amount',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    reason = _i1.ColumnString(
      'reason',
      this,
    );
    gatewayRefundId = _i1.ColumnString(
      'gatewayRefundId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final RefundRequestUpdateTable updateTable;

  late final _i1.ColumnInt bookingId;

  late final _i1.ColumnString userId;

  late final _i1.ColumnDouble amount;

  late final _i1.ColumnString status;

  late final _i1.ColumnString reason;

  late final _i1.ColumnString gatewayRefundId;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    bookingId,
    userId,
    amount,
    status,
    reason,
    gatewayRefundId,
    createdAt,
    updatedAt,
  ];
}

class RefundRequestInclude extends _i1.IncludeObject {
  RefundRequestInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => RefundRequest.t;
}

class RefundRequestIncludeList extends _i1.IncludeList {
  RefundRequestIncludeList._({
    _i1.WhereExpressionBuilder<RefundRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RefundRequest.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RefundRequest.t;
}

class RefundRequestRepository {
  const RefundRequestRepository._();

  /// Returns a list of [RefundRequest]s matching the given query parameters.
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
  Future<List<RefundRequest>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RefundRequestTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RefundRequestTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RefundRequestTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RefundRequest>(
      where: where?.call(RefundRequest.t),
      orderBy: orderBy?.call(RefundRequest.t),
      orderByList: orderByList?.call(RefundRequest.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [RefundRequest] matching the given query parameters.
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
  Future<RefundRequest?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RefundRequestTable>? where,
    int? offset,
    _i1.OrderByBuilder<RefundRequestTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RefundRequestTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RefundRequest>(
      where: where?.call(RefundRequest.t),
      orderBy: orderBy?.call(RefundRequest.t),
      orderByList: orderByList?.call(RefundRequest.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RefundRequest] by its [id] or null if no such row exists.
  Future<RefundRequest?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RefundRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RefundRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [RefundRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<RefundRequest>> insert(
    _i1.DatabaseSession session,
    List<RefundRequest> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<RefundRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [RefundRequest] and returns the inserted row.
  ///
  /// The returned [RefundRequest] will have its `id` field set.
  Future<RefundRequest> insertRow(
    _i1.DatabaseSession session,
    RefundRequest row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RefundRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RefundRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RefundRequest>> update(
    _i1.DatabaseSession session,
    List<RefundRequest> rows, {
    _i1.ColumnSelections<RefundRequestTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RefundRequest>(
      rows,
      columns: columns?.call(RefundRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RefundRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RefundRequest> updateRow(
    _i1.DatabaseSession session,
    RefundRequest row, {
    _i1.ColumnSelections<RefundRequestTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RefundRequest>(
      row,
      columns: columns?.call(RefundRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RefundRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RefundRequest?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<RefundRequestUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RefundRequest>(
      id,
      columnValues: columnValues(RefundRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RefundRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RefundRequest>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<RefundRequestUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<RefundRequestTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RefundRequestTable>? orderBy,
    _i1.OrderByListBuilder<RefundRequestTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RefundRequest>(
      columnValues: columnValues(RefundRequest.t.updateTable),
      where: where(RefundRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RefundRequest.t),
      orderByList: orderByList?.call(RefundRequest.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RefundRequest]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RefundRequest>> delete(
    _i1.DatabaseSession session,
    List<RefundRequest> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RefundRequest>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RefundRequest].
  Future<RefundRequest> deleteRow(
    _i1.DatabaseSession session,
    RefundRequest row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RefundRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RefundRequest>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RefundRequestTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RefundRequest>(
      where: where(RefundRequest.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RefundRequestTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RefundRequest>(
      where: where?.call(RefundRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RefundRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RefundRequestTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RefundRequest>(
      where: where(RefundRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
