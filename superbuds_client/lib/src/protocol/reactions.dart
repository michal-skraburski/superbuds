/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'listeningHistory.dart' as _i2;

abstract class Reaction implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String reactor;

  String reaction;

  DateTime timestamp;

  int listenObjId;

  _i2.ListeningHistory? listenObj;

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
