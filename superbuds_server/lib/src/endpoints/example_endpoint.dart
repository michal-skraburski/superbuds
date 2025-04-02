import 'package:serverpod/serverpod.dart' as pod;
import 'package:superbuds_server/src/generated/friends.dart';
import 'package:superbuds_server/src/generated/listeningHistory.dart';
import 'package:superbuds_server/src/generated/supermembers.dart';
import '../example_util.dart';
import 'package:postgres/postgres.dart' as postgres;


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

  Future<List<String>> getFriends(pod.Session session, String username)async{
      List<String> data = [];

      final res = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
      if(res.isEmpty){
        print("Couldn't find a userID for user: $username");
        return data;
      }

      final result = await Friends.db.find(
        session,
        where: (t) => t.friend2Id.equals(res[0].id) | t.friendId.equals(res[0].id),
      );

      for (var friend in result) {
        final friendId = friend.friendId == res[0].id ? friend.friendId: friend.friend2Id;
        final friendUser = await Supermembers.db.find(
          session,
          where: (t) => t.id.equals(friendId),
        );
        if (friendUser.isNotEmpty) {
          data.add(friendUser[0].username);
        } else {
          print("Couldn't find a userID for friend: $friendId");
        }
        }
        print("Sent list of friends of: $username");
        return data;
  }

  Future<String> addFriend(pod.Session session, String username, String newFriend) async{

  
      final userIDusername = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
      if (userIDusername.isEmpty) {
        print("Could not find userID for: $username");
        return "Could not find userID for: $username";
      }

      final userIDnewFriend = await Supermembers.db.find(session, where: (t) => t.username.equals(newFriend));
      if (userIDnewFriend.isEmpty) {
        print("Could not find userID for newFriend: $newFriend");
        return "Could not find userID for newFriend: $newFriend";
      }


      final friends = Friends(friend2Id: userIDusername[0].id!, friendId: userIDnewFriend[0].id!);

      await Friends.db.insertRow(session, friends);
      return "Success";

  }

  Future<String> removeFriend(pod.Session session, String username1, String username2) async{
    final user1removeID = await Supermembers.db.find(session, where: (t) => t.username.equals(username1));
    if (user1removeID.isEmpty) {
      print("Could not find userID for: $username1");
      return "Could not find userID for: $username1";
    }

    final user2removeID = await Supermembers.db.find(session, where: (t) => t.username.equals(username2));
    if (user2removeID.isEmpty) {
      print("Could not find userID for username: $username2");
      return "Could not find userID for username: $username2";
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
      return "Success";
    }

    print("Failed to remove friendship between $username1 and $username2");
    return "Error";
  }

  Future<String> addUser(pod.Session session, String username, String spotifyuserid , String password) async{
    final existingUser = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (existingUser.isNotEmpty) {
      print("Username is already taken: $username");
      return "Username is already taken";
    }

    final newUser = Supermembers(username: username, password: password, spotifyuserid: spotifyuserid);
    await Supermembers.db.insertRow(session, newUser);

    print("Successfully added user: $username");
    return "Success";
  }

  Future<String> getUserID(pod.Session session, String username) async{
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      return "Could not find userID for: $username";
    }

    print("Successfully found userID for: $username");
    return user[0].id.toString();
  }
  Future<String> getUser(pod.Session session, String username) async{
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      return "Could not find userID for: $username";
    }

    print("Successfully found user: $username");
    return "Success";
  }

  Future<String> removeUser(pod.Session session, String username) async{
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      return "Could not find userID for: $username";
    }

    final result = await Supermembers.db.deleteWhere(
      session,
      where: (t) => t.username.equals(username),
    );

    if (result.isEmpty) {
      print("Successfully removed user: $username");
      return "Success";
    }

    print("Failed to remove user: $username");
    return "Error";
  }

  Future<String> addRecentlyListenedEntry(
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
      return "Could not find userID for: $username";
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
    return "RecentlyListenedEntry Successfully Added";
  }

  Future<List<ListeningHistory>> getRecentlyListenedSongs(pod.Session session, String username) async {
    final user = await Supermembers.db.find(session, where: (t) => t.username.equals(username));
    if (user.isEmpty) {
      print("Could not find userID for: $username");
      return [];
    }

    final recentlyListenedSongs = await ListeningHistory.db.find(
      session,
      where: (t) => t.userId.equals(user[0].id!),
      limit: 20,
    );

    print("Successfully retrieved recently listened songs for user: $username");
    return recentlyListenedSongs;
  }


}


