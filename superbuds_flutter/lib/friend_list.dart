import 'package:flutter/material.dart';
import 'package:superbuds_client/superbuds_client.dart';
import 'package:superbuds_flutter/main.dart';
import 'add_friend.dart';
import 'package:google_fonts/google_fonts.dart';


class FriendList extends StatefulWidget {
  final Supermembers user;
  const FriendList({
    super.key,
    required this.user
  });

  @override
  State<FriendList> createState() => _FriendListState();
}

class _FriendListState extends State<FriendList> {
  List<Supermembers> friendsDB = [];

  void getFriendsFromDB() {
    client.example.getFriendsByUser(widget.user)
        .then((success) {
      setState(() {
        friendsDB = success;
      });
      return success;
    })
        .catchError((error) {
      setState(() {
        print("FRIENDS_LIST ERROR: Couldn't get friends list from database: $error");
      });
      throw error; // or return a default value if appropriate
    });
  }

  // Test the list by adding some friends
  Future<void> addFriendTest() async {
    // client.example.addUser("Testing2", "300", "Yurrr123");
    // client.example.addUser("Testing3", "400", "Yurrr456");
    // client.example.addUser("Testing4", "500", "Yurrr789");
    // client.example.addUser("Testing5", "600", "Yurrr101112");

    client.example.addFriend(widget.user.username, "Testing2");
    client.example.addFriend(widget.user.username, "Testing3");
    client.example.addFriend(widget.user.username, "Testing4");
    client.example.addFriend(widget.user.username, "Testing5");
  }

  @override void initState() {
    addFriendTest();
    getFriendsFromDB();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF54C6EB),
      appBar: AppBar(
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 2.0),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white,
              width: 3.0
            ),
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Text(
              "Your friends!",
              style: GoogleFonts.kanit(),
          ),
        ),
        backgroundColor: const Color(0xFF06D6A0),
        actions: [
          IconButton(icon: Icon(Icons.person_add),
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => AddFriend(user: widget.user)),
            );
          })
        ],

      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: ListView.separated(
              padding: const EdgeInsets.all(8),
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                    color: Colors.white,
                  ),
                  child: Center(child: Text(
                      friendsDB[index].username,
                      style: GoogleFonts.kanit(
                      fontSize: 30
                  ),)
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) => const Divider(),
              itemCount: friendsDB.length
          ),
        ),
      ),
    );
  }
}
