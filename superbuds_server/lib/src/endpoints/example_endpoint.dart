import 'dart:ffi';
import 'dart:math';

import 'package:serverpod/serverpod.dart' as pod;
import 'package:superbuds_server/src/generated/friends.dart';
import 'package:superbuds_server/src/generated/listeningHistory.dart';
import 'package:superbuds_server/src/generated/protocol.dart';
import 'package:superbuds_server/src/generated/supermembers.dart';
import '../example_util.dart';


// This is an example endpoint of your server. It's best practice to use the
// `Endpoint` ending of the class name, but it will be removed when accessing
// the endpoint from the client. I.e., this endpoint can be accessed through
// `client.example` on the client side.

// After adding or modifying an endpoint, you will need to run
// `serverpod generate` to update the server and client code.
class ExampleEndpoint extends pod.Endpoint {
  // You create methods in your endpoint which are accessible from the client by
  // creating a public method with `Session` as its first parameter.
  // `bool`, `int`, `double`, `String`, `UuidValue`, `Duration`, `DateTime`, `ByteData`,
  // and other serializable classes, exceptions and enums from your from your `protocol` directory.
  // The methods should return a typed future; the same types as for the parameters are
  // supported. The `session` object provides access to the database, logging,
  // passwords, and information about the request being made to the server.
  

  Future<String> hello(pod.Session session, String name) async {
    // final conn = await postgres.Connection.open(postgres.Endpoint(
    //   host: 'localhost',
    //   database: 'jjb22189',
    //   username: 'jjb22189',
    //   password: 'aileex3lahMu',
    // ));    
    
    //final result = await conn.execute("SELECT * FROM supermembers;");
    final result = Supermembers.db.find(session);
    print(result); // first row and first field
    return ExampleUtil.buildGreeting(name);
  }

  Future<List<Supermembers>> getFriendsByUser(pod.Session session, Supermembers user) async{
      List<Supermembers> data = [];


      final result = await Friends.db.find(
        session,
        where: (t) => t.friend2Id.equals(user.id) | t.friendId.equals(user.id),
      );

      for (var friend in result) {
        final friendId = friend.friendId == user.id ? friend.friend2Id: friend.friendId;
        final friendUser = await Supermembers.db.find(
          session,
          where: (t) => t.id.equals(friendId),
        );
        if (friendUser.isNotEmpty) {
          data.add(friendUser[0]);
        } else {
          print("Couldn't find a userID for friend: $friendId");
          throw ResultException(message:"Couldn't find a userID for friend: $friendId", errorType: ErrorType.CouldNotFindUser);
        }
      }
      print("Sent list of friends of: ${user.username}");
      return data;
  }

  Future<List<Supermembers>> getFriends(pod.Session session, String username) async{
      List<Supermembers> data = [];

      final res = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
      if(res.isEmpty){
        throw ResultException(message:"Couldn't find a userID for user: $username", errorType: ErrorType.CouldNotFindUser);
      }

      final result = await Friends.db.find(
        session,
        where: (t) => t.friend2Id.equals(res[0].id) | t.friendId.equals(res[0].id),
      );

      for (var friend in result) {
        final friendId = friend.friendId == res[0].id ? friend.friend2Id: friend.friendId;
        final friendUser = await Supermembers.db.find(
          session,
          where: (t) => t.id.equals(friendId),
        );
        if (friendUser.isNotEmpty) {
          data.add(friendUser[0]);
        } else {
          print("Couldn't find a userID for friend: $friendId");
          throw ResultException(message:"Couldn't find a userID for friend: $friendId", errorType: ErrorType.CouldNotFindUser);
        }
      }
      print("Sent list of friends of: $username");
      return data;
  }

  Future<void> addFriendReq(pod.Session session, String username, String newFriend) async {
    try {
      // Fetch user IDs for the provided usernames
      final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
      if (user.isEmpty) {
        print("Could not find userID for: $username");
        throw ResultException(message:"Could not find userID for: $username", errorType: ErrorType.CouldNotFindUser);
      }

      final friend = await Supermembers.db.find(session, where: (t) => t.username.equals(newFriend));
      if (friend.isEmpty) {
        print("Could not find userID for: $newFriend");
        throw ResultException(message:"Could not find userID for: $newFriend", errorType: ErrorType.CouldNotFindUser);
      }

      // Check if a friend request already exists
      final existingRequest = await Friends.db.find(
        session,
        where: (t) => (t.friendId.equals(user[0].id) & t.friend2Id.equals(friend[0].id)) |
                      (t.friendId.equals(friend[0].id) & t.friend2Id.equals(user[0].id)),
      );

      if (existingRequest.isNotEmpty) {
        print("Friend request already exists between $username and $newFriend");
        throw ResultException(message:"Friend request already exists", errorType: ErrorType.FriendRequestAlreadyExists);
      }

      // Create a new friend request
      final friendRequest = Friends(
        friendId: user[0].id!,
        friend2Id: friend[0].id!,
        areFriends: false, // Indicates it's a request, not an established friendship
      );

      await Friends.db.insertRow(session, friendRequest);

      print("Friend request sent from $username to $newFriend");
    } catch (e) {
      print("Failed to send friend request: $e");
      rethrow;
    }
  }

  Future<void> acceptFriendReq(pod.Session session, Supermembers username, Supermembers newFriend) async {
    try {
      // Check if a friend request exists
      final existingRequest = await Friends.db.find(
        session,
        where: (t) => (t.friendId.equals(username.id) & t.friend2Id.equals(newFriend.id)) |
                      (t.friendId.equals(newFriend.id) & t.friend2Id.equals(username.id)),
      );

      if (existingRequest.isEmpty) {
        print("No friend request exists between ${username.username} and ${newFriend.username}");
        throw ResultException(message:"No friend request exists", errorType: ErrorType.NoFriendRequest);
      }

      // Update the existing request to establish friendship
      final updatedRequest = existingRequest[0];
      updatedRequest.areFriends = true;

      await Friends.db.updateRow(session, updatedRequest);

      print("Friend request accepted between ${username.username} and ${newFriend.username}");
    } catch (e) {
      print("Failed to accept friend request: $e");
      rethrow;
    }
  }

  Future<void> addFriend(pod.Session session, String username, String newFriend) async{
      final userIDusername = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
      if (userIDusername.isEmpty) {
        print("Could not find userID for: $username");
        throw ResultException(message:"Could not find userID for: $username", errorType: ErrorType.CouldNotFindUser);
      }

      final userIDnewFriend = await Supermembers.db.find(session, where: (t) => t.username.equals(newFriend));
      if (userIDnewFriend.isEmpty) {
        print("Could not find userID for newFriend: $newFriend");
        throw ResultException(message:"Could not find userID for newFriend: $newFriend", errorType: ErrorType.CouldNotFindUser);
      }


      final friends = Friends(friend2Id: userIDusername[0].id!, friendId: userIDnewFriend[0].id!, areFriends: true);
      try {
        await Friends.db.insertRow(session, friends);
      }catch(e) {
        print("Failed to add friend: $e");
        rethrow;
      }
  }

  Future<void> removeFriend(pod.Session session, String username1, String username2) async{
    final user1removeID = await Supermembers.db.find(session, where: (t) => t.username.equals(username1));
    if (user1removeID.isEmpty) {
      print("Could not find userID for: $username1");
      throw ResultException(message:"Could not find userID for: $username1", errorType: ErrorType.CouldNotFindUser);
    }

    final user2removeID = await Supermembers.db.find(session, where: (t) => t.username.equals(username2));
    if (user2removeID.isEmpty) {
      print("Could not find userID for username: $username2");
      throw ResultException(message:"Could not find userID for username: $username2", errorType: ErrorType.CouldNotFindUser);
    }

    final user1Id = user1removeID[0].id!;
    final user2Id = user2removeID[0].id!;
    final ids = [user1Id, user2Id]..sort();

    final result = await Friends.db.deleteWhere(
      session,
      where: (t) => t.friendId.equals(ids[0]) & t.friend2Id.equals(ids[1]),
    );

    if (result.isEmpty) {
      print("Successfully removed friendship between $username1 and $username2");
      return;
    }

    print("Failed to remove friendship between $username1 and $username2");
    throw ResultException(message:"Failed to remove friendship between $username1 and $username2", errorType: ErrorType.DatabaseError);
  }

  Future<void> addUser(pod.Session session, String username, String spotifyuserid , String password) async{
    final existingUser = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (existingUser.isNotEmpty) {
      print("Username is already taken: $username");
      throw ResultException(message:"Username is already taken", errorType: ErrorType.UsernameTaken);
    }

    final newUser = Supermembers(username: username, password: password, spotifyuserid: spotifyuserid);
    await Supermembers.db.insertRow(session, newUser);

    print("Successfully added user: $username");
  }

  Future<String> getUserID(pod.Session session, String username) async{
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      throw ResultException(message:"Could not find userID for: $username", errorType: ErrorType.CouldNotFindUser);
    }

    print("Successfully found userID for: $username");
    return user[0].id.toString();
  }
  Future<Supermembers> getUser(pod.Session session, String username) async{
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      throw ResultException(message:"Could not find userID for: $username", errorType: ErrorType.CouldNotFindUser);
    }

    print("Successfully found user: $username");
    return user[0];
  }

  Future<bool> removeUser(pod.Session session, String username) async{
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      throw ResultException(message:"Could not find userID for: $username", errorType: ErrorType.CouldNotFindUser);
    }

    final result = await Supermembers.db.deleteWhere(
      session,
      where: (t) => t.username.equals(username),
    );

    if (result.isEmpty) {
      print("Successfully removed user: $username");
      return true;
    }

    print("Failed to remove user: $username");
    throw ResultException(message:"Failed to remove user: $username", errorType: ErrorType.DatabaseError);
  }

  Future<bool> addRecentlyListenedEntry(
      pod.Session session,
      String username,
      String songname,
      String artist,
      DateTime timestamp,
      String imageUri)
  async {
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      throw ResultException(message:"Could not find userID for: $username", errorType: ErrorType.CouldNotFindUser);
    }

    final newEntry = ListeningHistory(
      username: username,
      songname: songname,
      userId: user[0].id!,
      user: user[0],
      artist: artist, // This is broken atm
      timestamp: timestamp,
      imageUri: imageUri,
    );

     ListeningHistory.db.insertRow(session, newEntry);

    print("Successfully added recently listened entry for user: $username");
    return true;  
  }

  Future<Supermembers> getUserByUsername(pod.Session session, String username) async {
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      throw ResultException(errorType: ErrorType.CouldNotFindUser,message:"Could not find userID for: $username");
    }

    print("Successfully found user: $username");
    return user[0];
  }

  Future<bool> areFriends(pod.Session sesh, Supermembers a, Supermembers b) async {
    final result = await Friends.db.find(
      sesh,
      where: (t) => (t.friendId.equals(a.id) & t.friend2Id.equals(b.id)) |
                   (t.friendId.equals(b.id) & t.friend2Id.equals(a.id)),
    );

    return result.isNotEmpty;
  }

  Future<List<ListeningHistory>> getRecentlyListenedSongs(pod.Session session, String username) async {
    try {
      final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
      if (user.isEmpty) {
        final errorMessage = "Could not find userID for: $username";
        print(errorMessage);
        throw ResultException(message: errorMessage, errorType: ErrorType.CouldNotFindUser);
      }

      final recentlyListenedSongs = await ListeningHistory.db.find(
        session,
        where: (t) => t.userId.equals(user[0].id!),
        limit: 20,
      );

      print("Successfully retrieved recently listened songs for user: $username");
      return recentlyListenedSongs;
    } catch (e) {
      print("Error retrieving recently listened songs: $e");
      rethrow;
    }
  }

  Future<List<ListeningHistory>> getRecentlyListenedUserAndFriends(pod.Session session, String username) async {
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      throw Exception("Could not find userID for: $username");
    }

    final friends = await Friends.db.find(
      session,
      where: (t) => t.friendId.equals(user[0].id!) | t.friend2Id.equals(user[0].id!),
    );

    final friendIds = friends.map((f) => f.friendId == user[0].id! ? f.friend2Id : f.friendId).toList();
    friendIds.add(user[0].id!);

    final recentlyListenedSongs = await ListeningHistory.db.find(
      session,
      where: (t) => t.userId.inSet(friendIds.toSet()),
      orderBy: (t) => t.timestamp,
      orderDescending: true,
      limit: 20,
    );

    print("Successfully retrieved recently listened songs for user and friends: $username");
    return recentlyListenedSongs;
  }

  Future<bool> addReaction(pod.Session session, String reaction, String reactor, int listenID, DateTime timestamp) async{
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(reactor));
      if (user.isEmpty) {
        print("Could not find userID for: $reactor");
        throw ResultException(message:"Could not find userID for: $reactor", errorType: ErrorType.CouldNotFindUser);
      }
    final row = Reaction(reactor: reactor, reaction: reaction, timestamp: timestamp, listenObjId: listenID);

    var count = await Reaction.db.count(session, where: (t) => t.listenObjId.equals(listenID)&(t.reactor.equals(reactor)));
    if(count > 0){
        final getRow = await Reaction.db.find(session, where: (t)=> t.listenObjId.equals(listenID)&t.reactor.equals(reactor));
        final rowU = Reaction(reactor: reactor, reaction: reaction, timestamp: timestamp, listenObjId: listenID, id: getRow.first.id);
        Reaction.db.updateRow(session, rowU);
    }else{
        Reaction.db.insertRow(session, row);
    }
    return true;
  }

  Future<List<Reaction>> getReactions(pod.Session session, int listenID) async{
    final reactions = await Reaction.db.find(session, where: (t)=>t.listenObjId.equals(listenID));
    return reactions;
  }


}