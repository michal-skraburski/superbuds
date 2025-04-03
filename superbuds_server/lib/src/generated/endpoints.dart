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
import '../endpoints/example_endpoint.dart' as _i2;
import 'package:superbuds_server/src/generated/supermembers.dart' as _i3;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'example': _i2.ExampleEndpoint()
        ..initialize(
          server,
          'example',
          null,
        )
    };
    connectors['example'] = _i1.EndpointConnector(
      name: 'example',
      endpoint: endpoints['example']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).hello(
            session,
            params['name'],
          ),
        ),
        'getFriendsByUser': _i1.MethodConnector(
          name: 'getFriendsByUser',
          params: {
            'user': _i1.ParameterDescription(
              name: 'user',
              type: _i1.getType<_i3.Supermembers>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).getFriendsByUser(
            session,
            params['user'],
          ),
        ),
        'getFriends': _i1.MethodConnector(
          name: 'getFriends',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).getFriends(
            session,
            params['username'],
          ),
        ),
        'addFriendReq': _i1.MethodConnector(
          name: 'addFriendReq',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newFriend': _i1.ParameterDescription(
              name: 'newFriend',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).addFriendReq(
            session,
            params['username'],
            params['newFriend'],
          ),
        ),
        'acceptFriendReq': _i1.MethodConnector(
          name: 'acceptFriendReq',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<_i3.Supermembers>(),
              nullable: false,
            ),
            'newFriend': _i1.ParameterDescription(
              name: 'newFriend',
              type: _i1.getType<_i3.Supermembers>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).acceptFriendReq(
            session,
            params['username'],
            params['newFriend'],
          ),
        ),
        'addFriend': _i1.MethodConnector(
          name: 'addFriend',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newFriend': _i1.ParameterDescription(
              name: 'newFriend',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).addFriend(
            session,
            params['username'],
            params['newFriend'],
          ),
        ),
        'removeFriend': _i1.MethodConnector(
          name: 'removeFriend',
          params: {
            'username1': _i1.ParameterDescription(
              name: 'username1',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'username2': _i1.ParameterDescription(
              name: 'username2',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).removeFriend(
            session,
            params['username1'],
            params['username2'],
          ),
        ),
        'addUser': _i1.MethodConnector(
          name: 'addUser',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'spotifyuserid': _i1.ParameterDescription(
              name: 'spotifyuserid',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).addUser(
            session,
            params['username'],
            params['spotifyuserid'],
            params['password'],
          ),
        ),
        'getUserID': _i1.MethodConnector(
          name: 'getUserID',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).getUserID(
            session,
            params['username'],
          ),
        ),
        'getUser': _i1.MethodConnector(
          name: 'getUser',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).getUser(
            session,
            params['username'],
          ),
        ),
        'removeUser': _i1.MethodConnector(
          name: 'removeUser',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).removeUser(
            session,
            params['username'],
          ),
        ),
        'addRecentlyListenedEntry': _i1.MethodConnector(
          name: 'addRecentlyListenedEntry',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'songname': _i1.ParameterDescription(
              name: 'songname',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'artist': _i1.ParameterDescription(
              name: 'artist',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'timestamp': _i1.ParameterDescription(
              name: 'timestamp',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'imageUri': _i1.ParameterDescription(
              name: 'imageUri',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint)
                  .addRecentlyListenedEntry(
            session,
            params['username'],
            params['songname'],
            params['artist'],
            params['timestamp'],
            params['imageUri'],
          ),
        ),
        'getUserByUsername': _i1.MethodConnector(
          name: 'getUserByUsername',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).getUserByUsername(
            session,
            params['username'],
          ),
        ),
        'areFriends': _i1.MethodConnector(
          name: 'areFriends',
          params: {
            'a': _i1.ParameterDescription(
              name: 'a',
              type: _i1.getType<_i3.Supermembers>(),
              nullable: false,
            ),
            'b': _i1.ParameterDescription(
              name: 'b',
              type: _i1.getType<_i3.Supermembers>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).areFriends(
            session,
            params['a'],
            params['b'],
          ),
        ),
        'getRecentlyListenedSongs': _i1.MethodConnector(
          name: 'getRecentlyListenedSongs',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint)
                  .getRecentlyListenedSongs(
            session,
            params['username'],
          ),
        ),
        'getRecentlyListenedUserAndFriends': _i1.MethodConnector(
          name: 'getRecentlyListenedUserAndFriends',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint)
                  .getRecentlyListenedUserAndFriends(
            session,
            params['username'],
          ),
        ),
        'addReaction': _i1.MethodConnector(
          name: 'addReaction',
          params: {
            'reaction': _i1.ParameterDescription(
              name: 'reaction',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'reactor': _i1.ParameterDescription(
              name: 'reactor',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'listenID': _i1.ParameterDescription(
              name: 'listenID',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'timestamp': _i1.ParameterDescription(
              name: 'timestamp',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).addReaction(
            session,
            params['reaction'],
            params['reactor'],
            params['listenID'],
            params['timestamp'],
          ),
        ),
        'getReactions': _i1.MethodConnector(
          name: 'getReactions',
          params: {
            'listenID': _i1.ParameterDescription(
              name: 'listenID',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['example'] as _i2.ExampleEndpoint).getReactions(
            session,
            params['listenID'],
          ),
        ),
      },
    );
  }
}
