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

abstract class Friends implements _i1.TableRow, _i1.ProtocolSerialization {
  Friends._({
    this.id,
    required this.friendId,
    this.friend,
    required this.friend2Id,
    this.friend2,
    required this.areFriends,
  });

  factory Friends({
    int? id,
    required int friendId,
    _i2.Supermembers? friend,
    required int friend2Id,
    _i2.Supermembers? friend2,
    required bool areFriends,
  }) = _FriendsImpl;

  factory Friends.fromJson(Map<String, dynamic> jsonSerialization) {
    return Friends(
      id: jsonSerialization['id'] as int?,
      friendId: jsonSerialization['friendId'] as int,
      friend: jsonSerialization['friend'] == null
          ? null
          : _i2.Supermembers.fromJson(
              (jsonSerialization['friend'] as Map<String, dynamic>)),
      friend2Id: jsonSerialization['friend2Id'] as int,
      friend2: jsonSerialization['friend2'] == null
          ? null
          : _i2.Supermembers.fromJson(
              (jsonSerialization['friend2'] as Map<String, dynamic>)),
      areFriends: jsonSerialization['areFriends'] as bool,
    );
  }

  static final t = FriendsTable();

  static const db = FriendsRepository._();

  @override
  int? id;

  int friendId;

  _i2.Supermembers? friend;

  int friend2Id;

  _i2.Supermembers? friend2;

  bool areFriends;

  @override
  _i1.Table get table => t;

  /// Returns a shallow copy of this [Friends]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Friends copyWith({
    int? id,
    int? friendId,
    _i2.Supermembers? friend,
    int? friend2Id,
    _i2.Supermembers? friend2,
    bool? areFriends,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'friendId': friendId,
      if (friend != null) 'friend': friend?.toJson(),
      'friend2Id': friend2Id,
      if (friend2 != null) 'friend2': friend2?.toJson(),
      'areFriends': areFriends,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'friendId': friendId,
      if (friend != null) 'friend': friend?.toJsonForProtocol(),
      'friend2Id': friend2Id,
      if (friend2 != null) 'friend2': friend2?.toJsonForProtocol(),
      'areFriends': areFriends,
    };
  }

  static FriendsInclude include({
    _i2.SupermembersInclude? friend,
    _i2.SupermembersInclude? friend2,
  }) {
    return FriendsInclude._(
      friend: friend,
      friend2: friend2,
    );
  }

  static FriendsIncludeList includeList({
    _i1.WhereExpressionBuilder<FriendsTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FriendsTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FriendsTable>? orderByList,
    FriendsInclude? include,
  }) {
    return FriendsIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Friends.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Friends.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FriendsImpl extends Friends {
  _FriendsImpl({
    int? id,
    required int friendId,
    _i2.Supermembers? friend,
    required int friend2Id,
    _i2.Supermembers? friend2,
    required bool areFriends,
  }) : super._(
          id: id,
          friendId: friendId,
          friend: friend,
          friend2Id: friend2Id,
          friend2: friend2,
          areFriends: areFriends,
        );

  /// Returns a shallow copy of this [Friends]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Friends copyWith({
    Object? id = _Undefined,
    int? friendId,
    Object? friend = _Undefined,
    int? friend2Id,
    Object? friend2 = _Undefined,
    bool? areFriends,
  }) {
    return Friends(
      id: id is int? ? id : this.id,
      friendId: friendId ?? this.friendId,
      friend: friend is _i2.Supermembers? ? friend : this.friend?.copyWith(),
      friend2Id: friend2Id ?? this.friend2Id,
      friend2:
          friend2 is _i2.Supermembers? ? friend2 : this.friend2?.copyWith(),
      areFriends: areFriends ?? this.areFriends,
    );
  }
}

class FriendsTable extends _i1.Table {
  FriendsTable({super.tableRelation}) : super(tableName: 'friends') {
    friendId = _i1.ColumnInt(
      'friendId',
      this,
    );
    friend2Id = _i1.ColumnInt(
      'friend2Id',
      this,
    );
    areFriends = _i1.ColumnBool(
      'areFriends',
      this,
    );
  }

  late final _i1.ColumnInt friendId;

  _i2.SupermembersTable? _friend;

  late final _i1.ColumnInt friend2Id;

  _i2.SupermembersTable? _friend2;

  late final _i1.ColumnBool areFriends;

  _i2.SupermembersTable get friend {
    if (_friend != null) return _friend!;
    _friend = _i1.createRelationTable(
      relationFieldName: 'friend',
      field: Friends.t.friendId,
      foreignField: _i2.Supermembers.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.SupermembersTable(tableRelation: foreignTableRelation),
    );
    return _friend!;
  }

  _i2.SupermembersTable get friend2 {
    if (_friend2 != null) return _friend2!;
    _friend2 = _i1.createRelationTable(
      relationFieldName: 'friend2',
      field: Friends.t.friend2Id,
      foreignField: _i2.Supermembers.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.SupermembersTable(tableRelation: foreignTableRelation),
    );
    return _friend2!;
  }

  @override
  List<_i1.Column> get columns => [
        id,
        friendId,
        friend2Id,
        areFriends,
      ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'friend') {
      return friend;
    }
    if (relationField == 'friend2') {
      return friend2;
    }
    return null;
  }
}

class FriendsInclude extends _i1.IncludeObject {
  FriendsInclude._({
    _i2.SupermembersInclude? friend,
    _i2.SupermembersInclude? friend2,
  }) {
    _friend = friend;
    _friend2 = friend2;
  }

  _i2.SupermembersInclude? _friend;

  _i2.SupermembersInclude? _friend2;

  @override
  Map<String, _i1.Include?> get includes => {
        'friend': _friend,
        'friend2': _friend2,
      };

  @override
  _i1.Table get table => Friends.t;
}

class FriendsIncludeList extends _i1.IncludeList {
  FriendsIncludeList._({
    _i1.WhereExpressionBuilder<FriendsTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Friends.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Friends.t;
}

class FriendsRepository {
  const FriendsRepository._();

  final attachRow = const FriendsAttachRowRepository._();

  /// Returns a list of [Friends]s matching the given query parameters.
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
  Future<List<Friends>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<FriendsTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FriendsTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FriendsTable>? orderByList,
    _i1.Transaction? transaction,
    FriendsInclude? include,
  }) async {
    return session.db.find<Friends>(
      where: where?.call(Friends.t),
      orderBy: orderBy?.call(Friends.t),
      orderByList: orderByList?.call(Friends.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Friends] matching the given query parameters.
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
  Future<Friends?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<FriendsTable>? where,
    int? offset,
    _i1.OrderByBuilder<FriendsTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FriendsTable>? orderByList,
    _i1.Transaction? transaction,
    FriendsInclude? include,
  }) async {
    return session.db.findFirstRow<Friends>(
      where: where?.call(Friends.t),
      orderBy: orderBy?.call(Friends.t),
      orderByList: orderByList?.call(Friends.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Friends] by its [id] or null if no such row exists.
  Future<Friends?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    FriendsInclude? include,
  }) async {
    return session.db.findById<Friends>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Friends]s in the list and returns the inserted rows.
  ///
  /// The returned [Friends]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Friends>> insert(
    _i1.Session session,
    List<Friends> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Friends>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Friends] and returns the inserted row.
  ///
  /// The returned [Friends] will have its `id` field set.
  Future<Friends> insertRow(
    _i1.Session session,
    Friends row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Friends>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Friends]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Friends>> update(
    _i1.Session session,
    List<Friends> rows, {
    _i1.ColumnSelections<FriendsTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Friends>(
      rows,
      columns: columns?.call(Friends.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Friends]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Friends> updateRow(
    _i1.Session session,
    Friends row, {
    _i1.ColumnSelections<FriendsTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Friends>(
      row,
      columns: columns?.call(Friends.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Friends]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Friends>> delete(
    _i1.Session session,
    List<Friends> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Friends>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Friends].
  Future<Friends> deleteRow(
    _i1.Session session,
    Friends row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Friends>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Friends>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<FriendsTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Friends>(
      where: where(Friends.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<FriendsTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Friends>(
      where: where?.call(Friends.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class FriendsAttachRowRepository {
  const FriendsAttachRowRepository._();

  /// Creates a relation between the given [Friends] and [Supermembers]
  /// by setting the [Friends]'s foreign key `friendId` to refer to the [Supermembers].
  Future<void> friend(
    _i1.Session session,
    Friends friends,
    _i2.Supermembers friend, {
    _i1.Transaction? transaction,
  }) async {
    if (friends.id == null) {
      throw ArgumentError.notNull('friends.id');
    }
    if (friend.id == null) {
      throw ArgumentError.notNull('friend.id');
    }

    var $friends = friends.copyWith(friendId: friend.id);
    await session.db.updateRow<Friends>(
      $friends,
      columns: [Friends.t.friendId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Friends] and [Supermembers]
  /// by setting the [Friends]'s foreign key `friend2Id` to refer to the [Supermembers].
  Future<void> friend2(
    _i1.Session session,
    Friends friends,
    _i2.Supermembers friend2, {
    _i1.Transaction? transaction,
  }) async {
    if (friends.id == null) {
      throw ArgumentError.notNull('friends.id');
    }
    if (friend2.id == null) {
      throw ArgumentError.notNull('friend2.id');
    }

    var $friends = friends.copyWith(friend2Id: friend2.id);
    await session.db.updateRow<Friends>(
      $friends,
      columns: [Friends.t.friend2Id],
      transaction: transaction,
    );
  }
}
