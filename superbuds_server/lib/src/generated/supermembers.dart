/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class Supermembers implements _i1.TableRow, _i1.ProtocolSerialization {
  Supermembers._({
    this.id,
    required this.username,
    required this.spotifyuserid,
    required this.password,
  });

  factory Supermembers({
    int? id,
    required String username,
    required String spotifyuserid,
    required String password,
  }) = _SupermembersImpl;

  factory Supermembers.fromJson(Map<String, dynamic> jsonSerialization) {
    return Supermembers(
      id: jsonSerialization['id'] as int?,
      username: jsonSerialization['username'] as String,
      spotifyuserid: jsonSerialization['spotifyuserid'] as String,
      password: jsonSerialization['password'] as String,
    );
  }

  static final t = SupermembersTable();

  static const db = SupermembersRepository._();

  @override
  int? id;

  String username;

  String spotifyuserid;

  String password;

  @override
  _i1.Table get table => t;

  /// Returns a shallow copy of this [Supermembers]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Supermembers copyWith({
    int? id,
    String? username,
    String? spotifyuserid,
    String? password,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'username': username,
      'spotifyuserid': spotifyuserid,
      'password': password,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'username': username,
      'spotifyuserid': spotifyuserid,
      'password': password,
    };
  }

  static SupermembersInclude include() {
    return SupermembersInclude._();
  }

  static SupermembersIncludeList includeList({
    _i1.WhereExpressionBuilder<SupermembersTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SupermembersTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SupermembersTable>? orderByList,
    SupermembersInclude? include,
  }) {
    return SupermembersIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Supermembers.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Supermembers.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SupermembersImpl extends Supermembers {
  _SupermembersImpl({
    int? id,
    required String username,
    required String spotifyuserid,
    required String password,
  }) : super._(
          id: id,
          username: username,
          spotifyuserid: spotifyuserid,
          password: password,
        );

  /// Returns a shallow copy of this [Supermembers]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Supermembers copyWith({
    Object? id = _Undefined,
    String? username,
    String? spotifyuserid,
    String? password,
  }) {
    return Supermembers(
      id: id is int? ? id : this.id,
      username: username ?? this.username,
      spotifyuserid: spotifyuserid ?? this.spotifyuserid,
      password: password ?? this.password,
    );
  }
}

class SupermembersTable extends _i1.Table {
  SupermembersTable({super.tableRelation}) : super(tableName: 'supermembers') {
    username = _i1.ColumnString(
      'username',
      this,
    );
    spotifyuserid = _i1.ColumnString(
      'spotifyuserid',
      this,
    );
    password = _i1.ColumnString(
      'password',
      this,
    );
  }

  late final _i1.ColumnString username;

  late final _i1.ColumnString spotifyuserid;

  late final _i1.ColumnString password;

  @override
  List<_i1.Column> get columns => [
        id,
        username,
        spotifyuserid,
        password,
      ];
}

class SupermembersInclude extends _i1.IncludeObject {
  SupermembersInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table get table => Supermembers.t;
}

class SupermembersIncludeList extends _i1.IncludeList {
  SupermembersIncludeList._({
    _i1.WhereExpressionBuilder<SupermembersTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Supermembers.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Supermembers.t;
}

class SupermembersRepository {
  const SupermembersRepository._();

  /// Returns a list of [Supermembers]s matching the given query parameters.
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
  Future<List<Supermembers>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SupermembersTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SupermembersTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SupermembersTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Supermembers>(
      where: where?.call(Supermembers.t),
      orderBy: orderBy?.call(Supermembers.t),
      orderByList: orderByList?.call(Supermembers.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Supermembers] matching the given query parameters.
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
  Future<Supermembers?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SupermembersTable>? where,
    int? offset,
    _i1.OrderByBuilder<SupermembersTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SupermembersTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Supermembers>(
      where: where?.call(Supermembers.t),
      orderBy: orderBy?.call(Supermembers.t),
      orderByList: orderByList?.call(Supermembers.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Supermembers] by its [id] or null if no such row exists.
  Future<Supermembers?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Supermembers>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Supermembers]s in the list and returns the inserted rows.
  ///
  /// The returned [Supermembers]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Supermembers>> insert(
    _i1.Session session,
    List<Supermembers> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Supermembers>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Supermembers] and returns the inserted row.
  ///
  /// The returned [Supermembers] will have its `id` field set.
  Future<Supermembers> insertRow(
    _i1.Session session,
    Supermembers row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Supermembers>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Supermembers]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Supermembers>> update(
    _i1.Session session,
    List<Supermembers> rows, {
    _i1.ColumnSelections<SupermembersTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Supermembers>(
      rows,
      columns: columns?.call(Supermembers.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Supermembers]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Supermembers> updateRow(
    _i1.Session session,
    Supermembers row, {
    _i1.ColumnSelections<SupermembersTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Supermembers>(
      row,
      columns: columns?.call(Supermembers.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Supermembers]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Supermembers>> delete(
    _i1.Session session,
    List<Supermembers> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Supermembers>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Supermembers].
  Future<Supermembers> deleteRow(
    _i1.Session session,
    Supermembers row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Supermembers>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Supermembers>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SupermembersTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Supermembers>(
      where: where(Supermembers.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SupermembersTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Supermembers>(
      where: where?.call(Supermembers.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
