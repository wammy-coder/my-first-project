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

abstract class Vendor implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = VendorTable();

  static const db = VendorRepository._();

  @override
  int? id;

  String name;

  String type;

  String contactName;

  String phone;

  String? email;

  double commissionPercent;

  bool active;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static VendorInclude include() {
    return VendorInclude._();
  }

  static VendorIncludeList includeList({
    _i1.WhereExpressionBuilder<VendorTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<VendorTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<VendorTable>? orderByList,
    VendorInclude? include,
  }) {
    return VendorIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Vendor.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Vendor.t),
      include: include,
    );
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

class VendorUpdateTable extends _i1.UpdateTable<VendorTable> {
  VendorUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> type(String value) => _i1.ColumnValue(
    table.type,
    value,
  );

  _i1.ColumnValue<String, String> contactName(String value) => _i1.ColumnValue(
    table.contactName,
    value,
  );

  _i1.ColumnValue<String, String> phone(String value) => _i1.ColumnValue(
    table.phone,
    value,
  );

  _i1.ColumnValue<String, String> email(String? value) => _i1.ColumnValue(
    table.email,
    value,
  );

  _i1.ColumnValue<double, double> commissionPercent(double value) =>
      _i1.ColumnValue(
        table.commissionPercent,
        value,
      );

  _i1.ColumnValue<bool, bool> active(bool value) => _i1.ColumnValue(
    table.active,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class VendorTable extends _i1.Table<int?> {
  VendorTable({super.tableRelation}) : super(tableName: 'vendors') {
    updateTable = VendorUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    contactName = _i1.ColumnString(
      'contactName',
      this,
    );
    phone = _i1.ColumnString(
      'phone',
      this,
    );
    email = _i1.ColumnString(
      'email',
      this,
    );
    commissionPercent = _i1.ColumnDouble(
      'commissionPercent',
      this,
    );
    active = _i1.ColumnBool(
      'active',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final VendorUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString type;

  late final _i1.ColumnString contactName;

  late final _i1.ColumnString phone;

  late final _i1.ColumnString email;

  late final _i1.ColumnDouble commissionPercent;

  late final _i1.ColumnBool active;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    type,
    contactName,
    phone,
    email,
    commissionPercent,
    active,
    createdAt,
  ];
}

class VendorInclude extends _i1.IncludeObject {
  VendorInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Vendor.t;
}

class VendorIncludeList extends _i1.IncludeList {
  VendorIncludeList._({
    _i1.WhereExpressionBuilder<VendorTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Vendor.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Vendor.t;
}

class VendorRepository {
  const VendorRepository._();

  /// Returns a list of [Vendor]s matching the given query parameters.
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
  Future<List<Vendor>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<VendorTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<VendorTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<VendorTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Vendor>(
      where: where?.call(Vendor.t),
      orderBy: orderBy?.call(Vendor.t),
      orderByList: orderByList?.call(Vendor.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Vendor] matching the given query parameters.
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
  Future<Vendor?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<VendorTable>? where,
    int? offset,
    _i1.OrderByBuilder<VendorTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<VendorTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Vendor>(
      where: where?.call(Vendor.t),
      orderBy: orderBy?.call(Vendor.t),
      orderByList: orderByList?.call(Vendor.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Vendor] by its [id] or null if no such row exists.
  Future<Vendor?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Vendor>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Vendor]s in the list and returns the inserted rows.
  ///
  /// The returned [Vendor]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Vendor>> insert(
    _i1.DatabaseSession session,
    List<Vendor> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Vendor>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Vendor] and returns the inserted row.
  ///
  /// The returned [Vendor] will have its `id` field set.
  Future<Vendor> insertRow(
    _i1.DatabaseSession session,
    Vendor row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Vendor>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Vendor]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Vendor>> update(
    _i1.DatabaseSession session,
    List<Vendor> rows, {
    _i1.ColumnSelections<VendorTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Vendor>(
      rows,
      columns: columns?.call(Vendor.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Vendor]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Vendor> updateRow(
    _i1.DatabaseSession session,
    Vendor row, {
    _i1.ColumnSelections<VendorTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Vendor>(
      row,
      columns: columns?.call(Vendor.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Vendor] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Vendor?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<VendorUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Vendor>(
      id,
      columnValues: columnValues(Vendor.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Vendor]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Vendor>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<VendorUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<VendorTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<VendorTable>? orderBy,
    _i1.OrderByListBuilder<VendorTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Vendor>(
      columnValues: columnValues(Vendor.t.updateTable),
      where: where(Vendor.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Vendor.t),
      orderByList: orderByList?.call(Vendor.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Vendor]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Vendor>> delete(
    _i1.DatabaseSession session,
    List<Vendor> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Vendor>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Vendor].
  Future<Vendor> deleteRow(
    _i1.DatabaseSession session,
    Vendor row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Vendor>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Vendor>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<VendorTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Vendor>(
      where: where(Vendor.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<VendorTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Vendor>(
      where: where?.call(Vendor.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Vendor] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<VendorTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Vendor>(
      where: where(Vendor.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
