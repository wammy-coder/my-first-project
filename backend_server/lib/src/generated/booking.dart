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

abstract class Booking
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Booking._({
    this.id,
    required this.userId,
    required this.tourId,
    required this.tourTitle,
    required this.location,
    required this.travellerName,
    required this.mobile,
    required this.bookingDate,
    required this.quantity,
    required this.totalAmount,
    required this.status,
    required this.paymentStatus,
    required this.createdAt,
  });

  factory Booking({
    int? id,
    required String userId,
    required int tourId,
    required String tourTitle,
    required String location,
    required String travellerName,
    required String mobile,
    required DateTime bookingDate,
    required int quantity,
    required double totalAmount,
    required String status,
    required String paymentStatus,
    required DateTime createdAt,
  }) = _BookingImpl;

  factory Booking.fromJson(Map<String, dynamic> jsonSerialization) {
    return Booking(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      tourId: jsonSerialization['tourId'] as int,
      tourTitle: jsonSerialization['tourTitle'] as String,
      location: jsonSerialization['location'] as String,
      travellerName: jsonSerialization['travellerName'] as String,
      mobile: jsonSerialization['mobile'] as String,
      bookingDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['bookingDate'],
      ),
      quantity: jsonSerialization['quantity'] as int,
      totalAmount: (jsonSerialization['totalAmount'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      paymentStatus: jsonSerialization['paymentStatus'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = BookingTable();

  static const db = BookingRepository._();

  @override
  int? id;

  String userId;

  int tourId;

  String tourTitle;

  String location;

  String travellerName;

  String mobile;

  DateTime bookingDate;

  int quantity;

  double totalAmount;

  String status;

  String paymentStatus;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Booking]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Booking copyWith({
    int? id,
    String? userId,
    int? tourId,
    String? tourTitle,
    String? location,
    String? travellerName,
    String? mobile,
    DateTime? bookingDate,
    int? quantity,
    double? totalAmount,
    String? status,
    String? paymentStatus,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Booking',
      if (id != null) 'id': id,
      'userId': userId,
      'tourId': tourId,
      'tourTitle': tourTitle,
      'location': location,
      'travellerName': travellerName,
      'mobile': mobile,
      'bookingDate': bookingDate.toJson(),
      'quantity': quantity,
      'totalAmount': totalAmount,
      'status': status,
      'paymentStatus': paymentStatus,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Booking',
      if (id != null) 'id': id,
      'userId': userId,
      'tourId': tourId,
      'tourTitle': tourTitle,
      'location': location,
      'travellerName': travellerName,
      'mobile': mobile,
      'bookingDate': bookingDate.toJson(),
      'quantity': quantity,
      'totalAmount': totalAmount,
      'status': status,
      'paymentStatus': paymentStatus,
      'createdAt': createdAt.toJson(),
    };
  }

  static BookingInclude include() {
    return BookingInclude._();
  }

  static BookingIncludeList includeList({
    _i1.WhereExpressionBuilder<BookingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<BookingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<BookingTable>? orderByList,
    BookingInclude? include,
  }) {
    return BookingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Booking.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Booking.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BookingImpl extends Booking {
  _BookingImpl({
    int? id,
    required String userId,
    required int tourId,
    required String tourTitle,
    required String location,
    required String travellerName,
    required String mobile,
    required DateTime bookingDate,
    required int quantity,
    required double totalAmount,
    required String status,
    required String paymentStatus,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         tourId: tourId,
         tourTitle: tourTitle,
         location: location,
         travellerName: travellerName,
         mobile: mobile,
         bookingDate: bookingDate,
         quantity: quantity,
         totalAmount: totalAmount,
         status: status,
         paymentStatus: paymentStatus,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Booking]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Booking copyWith({
    Object? id = _Undefined,
    String? userId,
    int? tourId,
    String? tourTitle,
    String? location,
    String? travellerName,
    String? mobile,
    DateTime? bookingDate,
    int? quantity,
    double? totalAmount,
    String? status,
    String? paymentStatus,
    DateTime? createdAt,
  }) {
    return Booking(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      tourId: tourId ?? this.tourId,
      tourTitle: tourTitle ?? this.tourTitle,
      location: location ?? this.location,
      travellerName: travellerName ?? this.travellerName,
      mobile: mobile ?? this.mobile,
      bookingDate: bookingDate ?? this.bookingDate,
      quantity: quantity ?? this.quantity,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class BookingUpdateTable extends _i1.UpdateTable<BookingTable> {
  BookingUpdateTable(super.table);

  _i1.ColumnValue<String, String> userId(String value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<int, int> tourId(int value) => _i1.ColumnValue(
    table.tourId,
    value,
  );

  _i1.ColumnValue<String, String> tourTitle(String value) => _i1.ColumnValue(
    table.tourTitle,
    value,
  );

  _i1.ColumnValue<String, String> location(String value) => _i1.ColumnValue(
    table.location,
    value,
  );

  _i1.ColumnValue<String, String> travellerName(String value) =>
      _i1.ColumnValue(
        table.travellerName,
        value,
      );

  _i1.ColumnValue<String, String> mobile(String value) => _i1.ColumnValue(
    table.mobile,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> bookingDate(DateTime value) =>
      _i1.ColumnValue(
        table.bookingDate,
        value,
      );

  _i1.ColumnValue<int, int> quantity(int value) => _i1.ColumnValue(
    table.quantity,
    value,
  );

  _i1.ColumnValue<double, double> totalAmount(double value) => _i1.ColumnValue(
    table.totalAmount,
    value,
  );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<String, String> paymentStatus(String value) =>
      _i1.ColumnValue(
        table.paymentStatus,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class BookingTable extends _i1.Table<int?> {
  BookingTable({super.tableRelation}) : super(tableName: 'bookings') {
    updateTable = BookingUpdateTable(this);
    userId = _i1.ColumnString(
      'userId',
      this,
    );
    tourId = _i1.ColumnInt(
      'tourId',
      this,
    );
    tourTitle = _i1.ColumnString(
      'tourTitle',
      this,
    );
    location = _i1.ColumnString(
      'location',
      this,
    );
    travellerName = _i1.ColumnString(
      'travellerName',
      this,
    );
    mobile = _i1.ColumnString(
      'mobile',
      this,
    );
    bookingDate = _i1.ColumnDateTime(
      'bookingDate',
      this,
    );
    quantity = _i1.ColumnInt(
      'quantity',
      this,
    );
    totalAmount = _i1.ColumnDouble(
      'totalAmount',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    paymentStatus = _i1.ColumnString(
      'paymentStatus',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final BookingUpdateTable updateTable;

  late final _i1.ColumnString userId;

  late final _i1.ColumnInt tourId;

  late final _i1.ColumnString tourTitle;

  late final _i1.ColumnString location;

  late final _i1.ColumnString travellerName;

  late final _i1.ColumnString mobile;

  late final _i1.ColumnDateTime bookingDate;

  late final _i1.ColumnInt quantity;

  late final _i1.ColumnDouble totalAmount;

  late final _i1.ColumnString status;

  late final _i1.ColumnString paymentStatus;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    userId,
    tourId,
    tourTitle,
    location,
    travellerName,
    mobile,
    bookingDate,
    quantity,
    totalAmount,
    status,
    paymentStatus,
    createdAt,
  ];
}

class BookingInclude extends _i1.IncludeObject {
  BookingInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Booking.t;
}

class BookingIncludeList extends _i1.IncludeList {
  BookingIncludeList._({
    _i1.WhereExpressionBuilder<BookingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Booking.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Booking.t;
}

class BookingRepository {
  const BookingRepository._();

  /// Returns a list of [Booking]s matching the given query parameters.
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
  Future<List<Booking>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<BookingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<BookingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<BookingTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Booking>(
      where: where?.call(Booking.t),
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Booking] matching the given query parameters.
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
  Future<Booking?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<BookingTable>? where,
    int? offset,
    _i1.OrderByBuilder<BookingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<BookingTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Booking>(
      where: where?.call(Booking.t),
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Booking] by its [id] or null if no such row exists.
  Future<Booking?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Booking>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Booking]s in the list and returns the inserted rows.
  ///
  /// The returned [Booking]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Booking>> insert(
    _i1.DatabaseSession session,
    List<Booking> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Booking>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Booking] and returns the inserted row.
  ///
  /// The returned [Booking] will have its `id` field set.
  Future<Booking> insertRow(
    _i1.DatabaseSession session,
    Booking row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Booking>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Booking]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Booking>> update(
    _i1.DatabaseSession session,
    List<Booking> rows, {
    _i1.ColumnSelections<BookingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Booking>(
      rows,
      columns: columns?.call(Booking.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Booking]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Booking> updateRow(
    _i1.DatabaseSession session,
    Booking row, {
    _i1.ColumnSelections<BookingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Booking>(
      row,
      columns: columns?.call(Booking.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Booking] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Booking?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<BookingUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Booking>(
      id,
      columnValues: columnValues(Booking.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Booking]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Booking>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<BookingUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<BookingTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<BookingTable>? orderBy,
    _i1.OrderByListBuilder<BookingTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Booking>(
      columnValues: columnValues(Booking.t.updateTable),
      where: where(Booking.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Booking.t),
      orderByList: orderByList?.call(Booking.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Booking]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Booking>> delete(
    _i1.DatabaseSession session,
    List<Booking> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Booking>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Booking].
  Future<Booking> deleteRow(
    _i1.DatabaseSession session,
    Booking row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Booking>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Booking>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<BookingTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Booking>(
      where: where(Booking.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<BookingTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Booking>(
      where: where?.call(Booking.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Booking] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<BookingTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Booking>(
      where: where(Booking.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
