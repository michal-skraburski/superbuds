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
import 'supermembers.dart' as _i2;

abstract class Friends implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int friendId;

  _i2.Supermembers? friend;

  int friend2Id;

  _i2.Supermembers? friend2;

  bool areFriends;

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
