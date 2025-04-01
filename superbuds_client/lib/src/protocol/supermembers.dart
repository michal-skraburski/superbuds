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

abstract class Supermembers implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String username;

  String spotifyuserid;

  String password;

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
