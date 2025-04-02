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
import 'dart:async' as _i2;
import 'package:dartz/dartz.dart' as _i3;
import 'package:superbuds_client/src/protocol/supermembers.dart' as _i4;
import 'package:superbuds_client/src/protocol/listeningHistory.dart' as _i5;
import 'protocol.dart' as _i6;

/// {@category Endpoint}
class EndpointExample extends _i1.EndpointRef {
  EndpointExample(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'example';

  _i2.Future<String> hello(String name) => caller.callServerEndpoint<String>(
        'example',
        'hello',
        {'name': name},
      );

  _i2.Future<List<String>> getFriends(String username) =>
      caller.callServerEndpoint<List<String>>(
        'example',
        'getFriends',
        {'username': username},
      );

  _i2.Future<_i3.Either<bool, String>> addFriendReq(
    _i4.Supermembers username,
    _i4.Supermembers newFriend,
  ) =>
      caller.callServerEndpoint<_i3.Either<bool, String>>(
        'example',
        'addFriendReq',
        {
          'username': username,
          'newFriend': newFriend,
        },
      );

  _i2.Future<_i3.Either<bool, String>> acceptFriendReq(
    _i4.Supermembers username,
    _i4.Supermembers newFriend,
  ) =>
      caller.callServerEndpoint<_i3.Either<bool, String>>(
        'example',
        'acceptFriendReq',
        {
          'username': username,
          'newFriend': newFriend,
        },
      );

  _i2.Future<String> addFriend(
    String username,
    String newFriend,
  ) =>
      caller.callServerEndpoint<String>(
        'example',
        'addFriend',
        {
          'username': username,
          'newFriend': newFriend,
        },
      );

  _i2.Future<String> removeFriend(
    String username1,
    String username2,
  ) =>
      caller.callServerEndpoint<String>(
        'example',
        'removeFriend',
        {
          'username1': username1,
          'username2': username2,
        },
      );

  _i2.Future<String> addUser(
    String username,
    String spotifyuserid,
    String password,
  ) =>
      caller.callServerEndpoint<String>(
        'example',
        'addUser',
        {
          'username': username,
          'spotifyuserid': spotifyuserid,
          'password': password,
        },
      );

  _i2.Future<String> getUserID(String username) =>
      caller.callServerEndpoint<String>(
        'example',
        'getUserID',
        {'username': username},
      );

  _i2.Future<String> getUser(String username) =>
      caller.callServerEndpoint<String>(
        'example',
        'getUser',
        {'username': username},
      );

  _i2.Future<String> removeUser(String username) =>
      caller.callServerEndpoint<String>(
        'example',
        'removeUser',
        {'username': username},
      );

  _i2.Future<String> addRecentlyListenedEntry(
    String username,
    String songname,
    String artist,
    DateTime timestamp,
    String imageUri,
  ) =>
      caller.callServerEndpoint<String>(
        'example',
        'addRecentlyListenedEntry',
        {
          'username': username,
          'songname': songname,
          'artist': artist,
          'timestamp': timestamp,
          'imageUri': imageUri,
        },
      );

  _i2.Future<_i3.Option<_i4.Supermembers>> getUserByUsername(String username) =>
      caller.callServerEndpoint<_i3.Option<_i4.Supermembers>>(
        'example',
        'getUserByUsername',
        {'username': username},
      );

  _i2.Future<bool> areFriends(
    _i4.Supermembers a,
    _i4.Supermembers b,
  ) =>
      caller.callServerEndpoint<bool>(
        'example',
        'areFriends',
        {
          'a': a,
          'b': b,
        },
      );

  _i2.Future<List<_i5.ListeningHistory>> getRecentlyListenedSongs(
          String username) =>
      caller.callServerEndpoint<List<_i5.ListeningHistory>>(
        'example',
        'getRecentlyListenedSongs',
        {'username': username},
      );
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    _i1.AuthenticationKeyManager? authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )? onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
          host,
          _i6.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    example = EndpointExample(this);
  }

  late final EndpointExample example;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {'example': example};

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}
