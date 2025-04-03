import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:superbuds_client/superbuds_client.dart';
import 'main.dart';

class AddFriend extends StatefulWidget {
  final Supermembers user;
  const AddFriend({
    super.key,
    required this.user
  });

  @override
  State<AddFriend> createState() => _AddFriendState();
}

class _AddFriendState extends State<AddFriend> {
  // Controller used to get text from text field
  final controller = TextEditingController();

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    controller.dispose();
    super.dispose();
  }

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
              style: GoogleFonts.kanit(),
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Center(child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 2.0),
            decoration: BoxDecoration(
              border: Border.all(
                  color: Colors.white,
                  width: 3.0
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Text(
                "Who do you wanna be friends with?",
                style: GoogleFonts.kanit(
                  fontSize: 23
                )),
          )),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter username...',
              filled: true,
              fillColor: Colors.black12
            ),
          ),
          SizedBox(
            height: 100.0,
            width: 100.0,
            child: FloatingActionButton(
                onPressed: () {
                  client.example.addFriend(widget.user.username, controller.text).then((success) {
                    if (!mounted) return;
                    showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            content: Text(
                              "Friend Added",
                              style: TextStyle(fontSize: 20),),
                          );
                        });
                  }).catchError((handleError) {
                    if (!mounted) return;
                    showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            content: Text(
                                (handleError as ResultException).message,
                                style: TextStyle(fontSize: 20),),
                          );
                        });
                  });
                },
                tooltip: 'Send request',
                child: Text(
                    "Send",
                    style: GoogleFonts.kanit(
                      fontSize: 30
                    ),),),
          ),
        ],
      ),
    );
  }
}
