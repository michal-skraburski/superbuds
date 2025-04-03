import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:superbuds_client/superbuds_client.dart';
import 'package:superbuds_flutter/bottom_bar.dart';
import 'package:vibration/vibration.dart';
import 'main.dart';

class AddFriend extends StatefulWidget {
  final Supermembers user;
  const AddFriend({super.key, required this.user});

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
    final screenSize = MediaQuery.of(context).size;
    final buttonSize = screenSize.width * 0.25; // 25% of screen width
    final fontSize = screenSize.width * 0.06; // Responsive font size

    return Scaffold(
      backgroundColor: const Color(0xFF54C6EB),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.05),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenSize.width * 0.05,
                    vertical: screenSize.height * 0.02,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3.0),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Text(
                    "Who do you wanna be friends with?",
                    style: GoogleFonts.kanit(
                      fontSize: fontSize,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: 'Enter username...',
                  filled: true,
                  fillColor: Colors.black12,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: screenSize.width * 0.05,
                    vertical: screenSize.height * 0.02,
                  ),
                ),
                style: TextStyle(fontSize: fontSize * 0.8),
              ),
              SizedBox(
                height: buttonSize,
                width: buttonSize,
                child: FloatingActionButton(
                  onPressed: () async {
                    await Vibration.vibrate(duration: 100);
                    client.example
                        .addFriend(widget.user.username, controller.text)
                        .then((success) {
                      if (!mounted) return;
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            content: Text(
                              "Friend Added",
                              style: TextStyle(fontSize: fontSize),
                            ),
                          );
                        },
                      );
                    }).catchError((handleError) {
                      if (!mounted) return;
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            content: Text(
                              (handleError as ResultException).message,
                              style: TextStyle(fontSize: fontSize),
                            ),
                          );
                        },
                      );
                    });
                  },
                  tooltip: 'Send request',
                  child: Text(
                    "Send",
                    style: GoogleFonts.kanit(
                      fontSize: fontSize * 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: bottomBar(user: widget.user),
    );
  }
}
