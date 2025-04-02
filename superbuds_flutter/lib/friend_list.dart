import 'package:flutter/material.dart';
import 'package:group_list_view/group_list_view.dart';
import 'add_friend.dart';
import 'package:google_fonts/google_fonts.dart';


class FriendList extends StatefulWidget {
  const FriendList({super.key});

  @override
  State<FriendList> createState() => _FriendListState();
}

class _FriendListState extends State<FriendList> {
  Map<String, List> friends = {
    'A': ["Albert", "Array"],
    'B': ["BonBon", "Burbank"],
    'Y': ["Yurgang"]
  };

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
                MaterialPageRoute(builder: (context) => AddFriend()),
            );
          })
        ],

      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: GroupListView(
            sectionsCount: friends.keys
                .toList()
                .length,
            countOfItemInSection: (int section) {
              return friends.values.toList()[section].length;
            },
            itemBuilder: (BuildContext context, IndexPath index) {
              return Text(
                friends.values.toList()[index.section][index.index],
                style: TextStyle(color: Colors.white, fontSize: 18),
              );
            },
            groupHeaderBuilder: (BuildContext context, int section) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 15, vertical: 8),
                child: Text(
                  friends.keys.toList()[section],
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(height: 10),
            sectionSeparatorBuilder: (context, section) => SizedBox(height: 10),
          ),
        ),
      ),
    );
  }
}
