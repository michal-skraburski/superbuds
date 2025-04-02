import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddFriend extends StatefulWidget {
  const AddFriend({super.key});

  @override
  State<AddFriend> createState() => _AddFriendState();
}

class _AddFriendState extends State<AddFriend> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF54C6EB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF06D6A0),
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
              "Add Friend!",
              style: GoogleFonts.kanit(
                fontWeight: FontWeight.bold,
              ),
          ),
        ),
      ),
      body: Center(child: Text("Who do you wanna be friends with?")),
    );
  }
}
