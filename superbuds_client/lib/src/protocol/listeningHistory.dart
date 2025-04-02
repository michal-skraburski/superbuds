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

abstract class ListeningHistory implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  _i2.Supermembers? user;

  String username;

  String songname;

  String artist;

  DateTime timestamp;

  String? imageUri;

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
