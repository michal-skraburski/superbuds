import 'package:flutter/material.dart';
import 'package:superbuds_client/superbuds_client.dart';
import 'package:superbuds_flutter/main.dart';
import 'add_friend.dart';
import 'carousel.dart';
import 'bottom_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spotify_sdk/spotify_sdk.dart';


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

  @override void initState() {
    getFriendsFromDB();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF54C6EB),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3.0),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Text(
                    "Your friends!",
                    style: GoogleFonts.kanit(fontSize: 23),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ListView.separated(
                padding: const EdgeInsets.all(8),
                itemCount: friendsDB.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  return Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Text(
                        friendsDB[index].username,
                        style: GoogleFonts.kanit(fontSize: 30),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: bottomBar(user: widget.user),
    );
  }
  }
