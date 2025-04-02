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
import 'supermembers.dart' as _i2;

abstract class ListeningHistory
    implements _i1.TableRow, _i1.ProtocolSerialization {
  ListeningHistory._({
    this.id,
    required this.userId,
    this.user,
    required this.username,
    required this.songname,
    required this.artist,
    required this.timestamp,
    this.imageUri,
  });

  factory ListeningHistory({
    int? id,
    required int userId,
    _i2.Supermembers? user,
    required String username,
    required String songname,
    required String artist,
    required DateTime timestamp,
    String? imageUri,
  }) = _ListeningHistoryImpl;

  factory ListeningHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return ListeningHistory(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      user: jsonSerialization['user'] == null
          ? null
          : _i2.Supermembers.fromJson(
              (jsonSerialization['user'] as Map<String, dynamic>)),
      username: jsonSerialization['username'] as String,
      songname: jsonSerialization['songname'] as String,
      artist: jsonSerialization['artist'] as String,
      timestamp:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['timestamp']),
      imageUri: jsonSerialization['imageUri'] as String?,
    );
  }

  static final t = ListeningHistoryTable();

  static const db = ListeningHistoryRepository._();

  @override
  int? id;

  int userId;

  _i2.Supermembers? user;

  String username;

  String songname;

  String artist;

  DateTime timestamp;

  String? imageUri;

  @override
  _i1.Table get table => t;

  /// Returns a shallow copy of this [ListeningHistory]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ListeningHistory copyWith({
    int? id,
    int? userId,
    _i2.Supermembers? user,
    String? username,
    String? songname,
    String? artist,
    DateTime? timestamp,
    String? imageUri,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      if (user != null) 'user': user?.toJson(),
      'username': username,
      'songname': songname,
      'artist': artist,
      'timestamp': timestamp.toJson(),
      if (imageUri != null) 'imageUri': imageUri,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      if (user != null) 'user': user?.toJsonForProtocol(),
      'username': username,
      'songname': songname,
      'artist': artist,
      'timestamp': timestamp.toJson(),
      if (imageUri != null) 'imageUri': imageUri,
    };
  }

  static ListeningHistoryInclude include({_i2.SupermembersInclude? user}) {
    return ListeningHistoryInclude._(user: user);
  }

  static ListeningHistoryIncludeList includeList({
    _i1.WhereExpressionBuilder<ListeningHistoryTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ListeningHistoryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ListeningHistoryTable>? orderByList,
    ListeningHistoryInclude? include,
  }) {
    return ListeningHistoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ListeningHistory.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ListeningHistory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ListeningHistoryImpl extends ListeningHistory {
  _ListeningHistoryImpl({
    int? id,
    required int userId,
    _i2.Supermembers? user,
    required String username,
    required String songname,
    required String artist,
    required DateTime timestamp,
    String? imageUri,
  }) : super._(
          id: id,
          userId: userId,
          user: user,
          username: username,
          songname: songname,
          artist: artist,
          timestamp: timestamp,
          imageUri: imageUri,
        );

  /// Returns a shallow copy of this [ListeningHistory]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ListeningHistory copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? user = _Undefined,
    String? username,
    String? songname,
    String? artist,
    DateTime? timestamp,
    Object? imageUri = _Undefined,
  }) {
    return ListeningHistory(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      user: user is _i2.Supermembers? ? user : this.user?.copyWith(),
      username: username ?? this.username,
      songname: songname ?? this.songname,
      artist: artist ?? this.artist,
      timestamp: timestamp ?? this.timestamp,
      imageUri: imageUri is String? ? imageUri : this.imageUri,
    );
  }
}

class ListeningHistoryTable extends _i1.Table {
  ListeningHistoryTable({super.tableRelation})
      : super(tableName: 'listeninghistory') {
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    username = _i1.ColumnString(
      'username',
      this,
    );
    songname = _i1.ColumnString(
      'songname',
      this,
    );
    artist = _i1.ColumnString(
      'artist',
      this,
    );
    timestamp = _i1.ColumnDateTime(
      'timestamp',
      this,
    );
    imageUri = _i1.ColumnString(
      'imageUri',
      this,
    );
  }

  late final _i1.ColumnInt userId;

  _i2.SupermembersTable? _user;

  late final _i1.ColumnString username;

  late final _i1.ColumnString songname;

  late final _i1.ColumnString artist;

  late final _i1.ColumnDateTime timestamp;

  late final _i1.ColumnString imageUri;

  _i2.SupermembersTable get user {
    if (_user != null) return _user!;
    _user = _i1.createRelationTable(
      relationFieldName: 'user',
      field: ListeningHistory.t.userId,
      foreignField: _i2.Supermembers.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.SupermembersTable(tableRelation: foreignTableRelation),
    );
    return _user!;
  }

  @override
  List<_i1.Column> get columns => [
        id,
        userId,
        username,
        songname,
        artist,
        timestamp,
        imageUri,
      ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'user') {
      return user;
    }
    return null;
  }
}

class ListeningHistoryInclude extends _i1.IncludeObject {
  ListeningHistoryInclude._({_i2.SupermembersInclude? user}) {
    _user = user;
  }

  _i2.SupermembersInclude? _user;

  @override
  Map<String, _i1.Include?> get includes => {'user': _user};

  @override
  _i1.Table get table => ListeningHistory.t;
}

class ListeningHistoryIncludeList extends _i1.IncludeList {
  ListeningHistoryIncludeList._({
    _i1.WhereExpressionBuilder<ListeningHistoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ListeningHistory.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => ListeningHistory.t;
}

class ListeningHistoryRepository {
  const ListeningHistoryRepository._();

  final attachRow = const ListeningHistoryAttachRowRepository._();

  /// Returns a list of [ListeningHistory]s matching the given query parameters.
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
  Future<List<ListeningHistory>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ListeningHistoryTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ListeningHistoryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ListeningHistoryTable>? orderByList,
    _i1.Transaction? transaction,
    ListeningHistoryInclude? include,
  }) async {
    return session.db.find<ListeningHistory>(
      where: where?.call(ListeningHistory.t),
      orderBy: orderBy?.call(ListeningHistory.t),
      orderByList: orderByList?.call(ListeningHistory.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [ListeningHistory] matching the given query parameters.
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
  Future<ListeningHistory?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ListeningHistoryTable>? where,
    int? offset,
    _i1.OrderByBuilder<ListeningHistoryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ListeningHistoryTable>? orderByList,
    _i1.Transaction? transaction,
    ListeningHistoryInclude? include,
  }) async {
    return session.db.findFirstRow<ListeningHistory>(
      where: where?.call(ListeningHistory.t),
      orderBy: orderBy?.call(ListeningHistory.t),
      orderByList: orderByList?.call(ListeningHistory.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [ListeningHistory] by its [id] or null if no such row exists.
  Future<ListeningHistory?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    ListeningHistoryInclude? include,
  }) async {
    return session.db.findById<ListeningHistory>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [ListeningHistory]s in the list and returns the inserted rows.
  ///
  /// The returned [ListeningHistory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ListeningHistory>> insert(
    _i1.Session session,
    List<ListeningHistory> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ListeningHistory>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ListeningHistory] and returns the inserted row.
  ///
  /// The returned [ListeningHistory] will have its `id` field set.
  Future<ListeningHistory> insertRow(
    _i1.Session session,
    ListeningHistory row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ListeningHistory>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ListeningHistory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ListeningHistory>> update(
    _i1.Session session,
    List<ListeningHistory> rows, {
    _i1.ColumnSelections<ListeningHistoryTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ListeningHistory>(
      rows,
      columns: columns?.call(ListeningHistory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ListeningHistory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ListeningHistory> updateRow(
    _i1.Session session,
    ListeningHistory row, {
    _i1.ColumnSelections<ListeningHistoryTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ListeningHistory>(
      row,
      columns: columns?.call(ListeningHistory.t),
      transaction: transaction,
    );
  }

  /// Deletes all [ListeningHistory]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ListeningHistory>> delete(
    _i1.Session session,
    List<ListeningHistory> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ListeningHistory>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ListeningHistory].
  Future<ListeningHistory> deleteRow(
    _i1.Session session,
    ListeningHistory row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ListeningHistory>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ListeningHistory>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ListeningHistoryTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ListeningHistory>(
      where: where(ListeningHistory.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ListeningHistoryTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ListeningHistory>(
      where: where?.call(ListeningHistory.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class ListeningHistoryAttachRowRepository {
  const ListeningHistoryAttachRowRepository._();

  /// Creates a relation between the given [ListeningHistory] and [Supermembers]
  /// by setting the [ListeningHistory]'s foreign key `userId` to refer to the [Supermembers].
  Future<void> user(
    _i1.Session session,
    ListeningHistory listeningHistory,
    _i2.Supermembers user, {
    _i1.Transaction? transaction,
  }) async {
    if (listeningHistory.id == null) {
      throw ArgumentError.notNull('listeningHistory.id');
    }
    if (user.id == null) {
      throw ArgumentError.notNull('user.id');
    }

    var $listeningHistory = listeningHistory.copyWith(userId: user.id);
    await session.db.updateRow<ListeningHistory>(
      $listeningHistory,
      columns: [ListeningHistory.t.userId],
      transaction: transaction,
    );
  }
}
