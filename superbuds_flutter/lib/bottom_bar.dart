import 'package:flutter/material.dart';
import 'package:superbuds_client/superbuds_client.dart';
import 'package:superbuds_flutter/friend_list.dart';
import 'package:superbuds_flutter/main.dart';
import 'add_friend.dart';
import 'carousel.dart';
import 'package:spotify_sdk/spotify_sdk.dart';

class bottomBar extends StatefulWidget {
  final Supermembers user;
  const bottomBar({
    super.key,
    required this.user
  });

  @override
  State<bottomBar> createState() => _bottomBarState();
}

class _bottomBarState extends State<bottomBar> {
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 5.0,
      clipBehavior: Clip.antiAlias,
      color: const Color(0xFF06D6A0),
      child: SizedBox(
        height: kBottomNavigationBarHeight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          mainAxisSize: MainAxisSize.max,
          children: <Widget> [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 2.0),
              decoration: BoxDecoration(
                border: Border.all(
                    color: Colors.white,
                    width: 3.0
                ),
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: IconButton(icon: Icon(Icons.music_note_sharp, color: Colors.black, size: 35,), onPressed: () {
                if (ModalRoute.of(context)?.settings.name != '/carousel') {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => CarouselPage(
                                isConnected: true,
                                playerStateStream: SpotifySdk
                                    .subscribePlayerState(),
                                user: widget.user
                            ),
                          settings: RouteSettings(name: '/carousel'),
                      ));
                }
              }),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 2.0),
              decoration: BoxDecoration(
                border: Border.all(
                    color: Colors.white,
                    width: 3.0
                ),
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: IconButton(
                icon: Icon(Icons.groups_sharp, color: Colors.black, size: 35),
                onPressed: () {
                  if (ModalRoute.of(context)?.settings.name != '/friend-list') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FriendList(user: widget.user),
                        settings: RouteSettings(name: '/friend-list'), // Add route name
                      ),
                    );
                  }
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 2.0),
              decoration: BoxDecoration(
                border: Border.all(
                    color: Colors.white,
                    width: 3.0
                ),
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: IconButton(icon: Icon(Icons.person_add, color: Colors.black, size: 35,), onPressed: () {
                if (ModalRoute.of(context)?.settings.name != '/add-friend') {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddFriend(user: widget.user),
                        settings: RouteSettings(name: '/add-friend'), // Add route name
                      ));
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}
