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
import 'package:superbuds_client/src/protocol/supermembers.dart' as _i3;
import 'package:superbuds_client/src/protocol/listeningHistory.dart' as _i4;
import 'package:superbuds_client/src/protocol/reactions.dart' as _i5;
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

  _i2.Future<List<_i3.Supermembers>> getFriendsByUser(_i3.Supermembers user) =>
      caller.callServerEndpoint<List<_i3.Supermembers>>(
        'example',
        'getFriendsByUser',
        {'user': user},
      );

  _i2.Future<List<_i3.Supermembers>> getFriends(String username) =>
      caller.callServerEndpoint<List<_i3.Supermembers>>(
        'example',
        'getFriends',
        {'username': username},
      );

  _i2.Future<void> addFriendReq(
    String username,
    String newFriend,
  ) =>
      caller.callServerEndpoint<void>(
        'example',
        'addFriendReq',
        {
          'username': username,
          'newFriend': newFriend,
        },
      );

  _i2.Future<void> acceptFriendReq(
    _i3.Supermembers username,
    _i3.Supermembers newFriend,
  ) =>
      caller.callServerEndpoint<void>(
        'example',
        'acceptFriendReq',
        {
          'username': username,
          'newFriend': newFriend,
        },
      );

  _i2.Future<void> addFriend(
    String username,
    String newFriend,
  ) =>
      caller.callServerEndpoint<void>(
        'example',
        'addFriend',
        {
          'username': username,
          'newFriend': newFriend,
        },
      );

  _i2.Future<void> removeFriend(
    String username1,
    String username2,
  ) =>
      caller.callServerEndpoint<void>(
        'example',
        'removeFriend',
        {
          'username1': username1,
          'username2': username2,
        },
      );

  _i2.Future<void> addUser(
    String username,
    String spotifyuserid,
    String password,
  ) =>
      caller.callServerEndpoint<void>(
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

  _i2.Future<_i3.Supermembers> getUser(String username) =>
      caller.callServerEndpoint<_i3.Supermembers>(
        'example',
        'getUser',
        {'username': username},
      );

  _i2.Future<bool> removeUser(String username) =>
      caller.callServerEndpoint<bool>(
        'example',
        'removeUser',
        {'username': username},
      );

  _i2.Future<bool> addRecentlyListenedEntry(
    String username,
    String songname,
    String artist,
    DateTime timestamp,
    String imageUri,
  ) =>
      caller.callServerEndpoint<bool>(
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

  _i2.Future<_i3.Supermembers> getUserByUsername(String username) =>
      caller.callServerEndpoint<_i3.Supermembers>(
        'example',
        'getUserByUsername',
        {'username': username},
      );

  _i2.Future<bool> areFriends(
    _i3.Supermembers a,
    _i3.Supermembers b,
  ) =>
      caller.callServerEndpoint<bool>(
        'example',
        'areFriends',
        {
          'a': a,
          'b': b,
        },
      );

  _i2.Future<List<_i4.ListeningHistory>> getRecentlyListenedSongs(
          String username) =>
      caller.callServerEndpoint<List<_i4.ListeningHistory>>(
        'example',
        'getRecentlyListenedSongs',
        {'username': username},
      );

  _i2.Future<List<_i4.ListeningHistory>> getRecentlyListenedUserAndFriends(
          String username) =>
      caller.callServerEndpoint<List<_i4.ListeningHistory>>(
        'example',
        'getRecentlyListenedUserAndFriends',
        {'username': username},
      );

  _i2.Future<bool> addReaction(
    String reaction,
    String reactor,
    int listenID,
    DateTime timestamp,
  ) =>
      caller.callServerEndpoint<bool>(
        'example',
        'addReaction',
        {
          'reaction': reaction,
          'reactor': reactor,
          'listenID': listenID,
          'timestamp': timestamp,
        },
      );

  _i2.Future<List<_i5.Reaction>> getReactions(int listenID) =>
      caller.callServerEndpoint<List<_i5.Reaction>>(
        'example',
        'getReactions',
        {'listenID': listenID},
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
