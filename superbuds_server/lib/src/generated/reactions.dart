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
import 'listeningHistory.dart' as _i2;

abstract class Reaction implements _i1.TableRow, _i1.ProtocolSerialization {
  Reaction._({
    this.id,
    required this.reactor,
    required this.reaction,
    required this.timestamp,
    required this.listenObjId,
    this.listenObj,
  });

  factory Reaction({
    int? id,
    required String reactor,
    required String reaction,
    required DateTime timestamp,
    required int listenObjId,
    _i2.ListeningHistory? listenObj,
  }) = _ReactionImpl;

  factory Reaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return Reaction(
      id: jsonSerialization['id'] as int?,
      reactor: jsonSerialization['reactor'] as String,
      reaction: jsonSerialization['reaction'] as String,
      timestamp:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['timestamp']),
      listenObjId: jsonSerialization['listenObjId'] as int,
      listenObj: jsonSerialization['listenObj'] == null
          ? null
          : _i2.ListeningHistory.fromJson(
              (jsonSerialization['listenObj'] as Map<String, dynamic>)),
    );
  }

  static final t = ReactionTable();

  static const db = ReactionRepository._();

  @override
  int? id;

  String reactor;

  String reaction;

  DateTime timestamp;

  int listenObjId;

  _i2.ListeningHistory? listenObj;

  @override
  _i1.Table get table => t;

  /// Returns a shallow copy of this [Reaction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Reaction copyWith({
    int? id,
    String? reactor,
    String? reaction,
    DateTime? timestamp,
    int? listenObjId,
    _i2.ListeningHistory? listenObj,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'reactor': reactor,
      'reaction': reaction,
      'timestamp': timestamp.toJson(),
      'listenObjId': listenObjId,
      if (listenObj != null) 'listenObj': listenObj?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'reactor': reactor,
      'reaction': reaction,
      'timestamp': timestamp.toJson(),
      'listenObjId': listenObjId,
      if (listenObj != null) 'listenObj': listenObj?.toJsonForProtocol(),
    };
  }

  static ReactionInclude include({_i2.ListeningHistoryInclude? listenObj}) {
    return ReactionInclude._(listenObj: listenObj);
  }

  static ReactionIncludeList includeList({
    _i1.WhereExpressionBuilder<ReactionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReactionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReactionTable>? orderByList,
    ReactionInclude? include,
  }) {
    return ReactionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Reaction.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Reaction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReactionImpl extends Reaction {
  _ReactionImpl({
    int? id,
    required String reactor,
    required String reaction,
    required DateTime timestamp,
    required int listenObjId,
    _i2.ListeningHistory? listenObj,
  }) : super._(
          id: id,
          reactor: reactor,
          reaction: reaction,
          timestamp: timestamp,
          listenObjId: listenObjId,
          listenObj: listenObj,
        );

  /// Returns a shallow copy of this [Reaction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Reaction copyWith({
    Object? id = _Undefined,
    String? reactor,
    String? reaction,
    DateTime? timestamp,
    int? listenObjId,
    Object? listenObj = _Undefined,
  }) {
    return Reaction(
      id: id is int? ? id : this.id,
      reactor: reactor ?? this.reactor,
      reaction: reaction ?? this.reaction,
      timestamp: timestamp ?? this.timestamp,
      listenObjId: listenObjId ?? this.listenObjId,
      listenObj: listenObj is _i2.ListeningHistory?
          ? listenObj
          : this.listenObj?.copyWith(),
    );
  }
}

class ReactionTable extends _i1.Table {
  ReactionTable({super.tableRelation}) : super(tableName: 'reaction') {
    reactor = _i1.ColumnString(
      'reactor',
      this,
    );
    reaction = _i1.ColumnString(
      'reaction',
      this,
    );
    timestamp = _i1.ColumnDateTime(
      'timestamp',
      this,
    );
    listenObjId = _i1.ColumnInt(
      'listenObjId',
      this,
    );
  }

  late final _i1.ColumnString reactor;

  late final _i1.ColumnString reaction;

  late final _i1.ColumnDateTime timestamp;

  late final _i1.ColumnInt listenObjId;

  _i2.ListeningHistoryTable? _listenObj;

  _i2.ListeningHistoryTable get listenObj {
    if (_listenObj != null) return _listenObj!;
    _listenObj = _i1.createRelationTable(
      relationFieldName: 'listenObj',
      field: Reaction.t.listenObjId,
      foreignField: _i2.ListeningHistory.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.ListeningHistoryTable(tableRelation: foreignTableRelation),
    );
    return _listenObj!;
  }

  @override
  List<_i1.Column> get columns => [
        id,
        reactor,
        reaction,
        timestamp,
        listenObjId,
      ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'listenObj') {
      return listenObj;
    }
    return null;
  }
}

class ReactionInclude extends _i1.IncludeObject {
  ReactionInclude._({_i2.ListeningHistoryInclude? listenObj}) {
    _listenObj = listenObj;
  }

  _i2.ListeningHistoryInclude? _listenObj;

  @override
  Map<String, _i1.Include?> get includes => {'listenObj': _listenObj};

  @override
  _i1.Table get table => Reaction.t;
}

class ReactionIncludeList extends _i1.IncludeList {
  ReactionIncludeList._({
    _i1.WhereExpressionBuilder<ReactionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Reaction.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table get table => Reaction.t;
}

class ReactionRepository {
  const ReactionRepository._();

  final attachRow = const ReactionAttachRowRepository._();

  /// Returns a list of [Reaction]s matching the given query parameters.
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
  Future<List<Reaction>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ReactionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReactionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReactionTable>? orderByList,
    _i1.Transaction? transaction,
    ReactionInclude? include,
  }) async {
    return session.db.find<Reaction>(
      where: where?.call(Reaction.t),
      orderBy: orderBy?.call(Reaction.t),
      orderByList: orderByList?.call(Reaction.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Reaction] matching the given query parameters.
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
  Future<Reaction?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ReactionTable>? where,
    int? offset,
    _i1.OrderByBuilder<ReactionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReactionTable>? orderByList,
    _i1.Transaction? transaction,
    ReactionInclude? include,
  }) async {
    return session.db.findFirstRow<Reaction>(
      where: where?.call(Reaction.t),
      orderBy: orderBy?.call(Reaction.t),
      orderByList: orderByList?.call(Reaction.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Reaction] by its [id] or null if no such row exists.
  Future<Reaction?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    ReactionInclude? include,
  }) async {
    return session.db.findById<Reaction>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Reaction]s in the list and returns the inserted rows.
  ///
  /// The returned [Reaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Reaction>> insert(
    _i1.Session session,
    List<Reaction> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Reaction>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Reaction] and returns the inserted row.
  ///
  /// The returned [Reaction] will have its `id` field set.
  Future<Reaction> insertRow(
    _i1.Session session,
    Reaction row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Reaction>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Reaction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Reaction>> update(
    _i1.Session session,
    List<Reaction> rows, {
    _i1.ColumnSelections<ReactionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Reaction>(
      rows,
      columns: columns?.call(Reaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Reaction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Reaction> updateRow(
    _i1.Session session,
    Reaction row, {
    _i1.ColumnSelections<ReactionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Reaction>(
      row,
      columns: columns?.call(Reaction.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Reaction]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Reaction>> delete(
    _i1.Session session,
    List<Reaction> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Reaction>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Reaction].
  Future<Reaction> deleteRow(
    _i1.Session session,
    Reaction row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Reaction>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Reaction>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ReactionTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Reaction>(
      where: where(Reaction.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ReactionTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Reaction>(
      where: where?.call(Reaction.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class ReactionAttachRowRepository {
  const ReactionAttachRowRepository._();

  /// Creates a relation between the given [Reaction] and [ListeningHistory]
  /// by setting the [Reaction]'s foreign key `listenObjId` to refer to the [ListeningHistory].
  Future<void> listenObj(
    _i1.Session session,
    Reaction reaction,
    _i2.ListeningHistory listenObj, {
    _i1.Transaction? transaction,
  }) async {
    if (reaction.id == null) {
      throw ArgumentError.notNull('reaction.id');
    }
    if (listenObj.id == null) {
      throw ArgumentError.notNull('listenObj.id');
    }

    var $reaction = reaction.copyWith(listenObjId: listenObj.id);
    await session.db.updateRow<Reaction>(
      $reaction,
      columns: [Reaction.t.listenObjId],
      transaction: transaction,
    );
  }
}
