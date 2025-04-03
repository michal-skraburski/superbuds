import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:logger/logger.dart';
import 'package:spotify_sdk/spotify_sdk.dart';
import 'package:spotify_sdk/models/player_state.dart';
import 'package:spotify_sdk/models/image_uri.dart';
import 'package:intl/intl.dart';
import 'package:superbuds_client/superbuds_client.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:superbuds_flutter/add_friend.dart';
import 'package:superbuds_flutter/bottom_bar.dart';
import 'package:superbuds_flutter/friend_list.dart';
import 'package:vibration/vibration.dart';

import 'main.dart';

class CarouselPage extends StatefulWidget {
  final bool isConnected;
  final Supermembers user;
  final Stream<PlayerState> playerStateStream;

  const CarouselPage({
    super.key,
    required this.isConnected,
    required this.playerStateStream,
    required this.user,
  });

  @override
  State<CarouselPage> createState() => _CarouselPageState();
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }
}

class ButtonWithText extends StatelessWidget {
  final dynamic color;

  final dynamic icon;

  final dynamic label;

  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }
}

class _CarouselPageState extends State<CarouselPage> {
  List<Map<String, dynamic>> recentlyListenedSongs = [];
  List<Map<String, dynamic>> fetchedSongs = [];
  PlayerState? currentPlayerState;
  bool _isLoading = true; // Add loading flag
  String _errorMessage = ''; // Add error message
  bool isEmojiPickerVisible = false;
  String selectedEmoji = '+';
  final Logger _logger = Logger(
    //filter: CustomLogFilter(), // custom logfilter can be used to have logs in release mode
    printer: PrettyPrinter(
      methodCount: 2, // number of method calls to be displayed
      errorMethodCount: 8, // number of method calls if stacktrace is provided
      lineLength: 120, // width of the output
      colors: true, // Colorful log messages
      printEmojis: true, // Print an emoji for each log message
    ),
  );

  @override
  void initState() {
    super.initState();
    if (widget.isConnected) {
      songToDatabase();
      fetchUserAndFriendsRecentOnly(); // Call the async function
      _logger.i("Yo we returned");
    } else {
      _isLoading = false;
    }
  }

  void songToDatabase() {
    widget.playerStateStream.listen((playerState) {
      if (playerState.track != null) {
        final currentTrack = {
          'songName': playerState.track!.name,
          'artist': playerState.track!.artist.name,
          'imageUri': playerState.track!.imageUri.raw,
        };

        final existingIndex = recentlyListenedSongs.indexWhere((track) =>
            track['songName'] == currentTrack['songName'] &&
            track['artist'] == currentTrack['artist']);

        if (existingIndex == -1) {
          setState(() {
            recentlyListenedSongs.insert(0, currentTrack);
            client.example
                .addRecentlyListenedEntry(
                    widget.user.username,
                    (playerState.track?.name).toString(),
                    (playerState.track?.artist.name).toString(),
                    DateTime.timestamp(),
                    (playerState.track?.imageUri.raw).toString())
                .catchError((e) {
              ;
              print(
                  "Error sending song to database: ${(e as ResultException).message}");
            });
            if (recentlyListenedSongs.length > 10) {
              recentlyListenedSongs.removeLast();
            }
            currentPlayerState = playerState;
          });

          // Send the current track to the database
          client.example
              .addRecentlyListenedEntry(
            "username",
            currentTrack['songName'].toString(),
            currentTrack['artist'].toString(),
            DateTime.now(),
            currentTrack['imageUri'].toString(),
          )
              .catchError((e) {
            print("Error sending song to database: $e");
          });
        }
      }
    });
  }

  Widget buildAlbumArt(String? imageUri, List<String> reactions) {
    if (imageUri == null) {
      return buildPlaceholderAlbumArt();
    }

    return FutureBuilder<Uint8List?>(
      future: SpotifySdk.getImage(
        imageUri: ImageUri(imageUri),
        dimension: ImageDimension.large,
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return buildPlaceholderAlbumArt(showLoading: true);
        }
        if (snapshot.hasError || !snapshot.hasData) {
          return buildPlaceholderAlbumArt(showError: true);
        }

        return Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(
                snapshot.data!,
                width: 250,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
            _buildReactionsOverlay(reactions),
          ],
        );
      },
    );
  }

  Widget _buildReactionsOverlay(List<String> reactions) {
    final screenSize = MediaQuery.of(context).size;
    final emojiSize = screenSize.width * 0.055; // Responsive emoji size
    final containerPadding = screenSize.width * 0.02;

    return Positioned.fill(
      child: Padding(
        padding: EdgeInsets.all(containerPadding),
        child: Align(
          alignment: Alignment.topRight,
          child: Wrap(
            spacing: screenSize.width * 0.015,
            runSpacing: screenSize.width * 0.015,
            children: reactions.map((emoji) {
              return Container(
                padding: EdgeInsets.all(containerPadding),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(screenSize.width * 0.05),
                ),
                child: Text(
                  emoji,
                  style: TextStyle(fontSize: emojiSize),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget buildPlaceholderAlbumArt(
      {bool showLoading = false, bool showError = false}) {
    final screenSize = MediaQuery.of(context).size;
    final placeholderSize = screenSize.width * 0.25; // 25% of screen width
    final iconSize = screenSize.width * 0.1;

    return Container(
      width: placeholderSize,
      height: placeholderSize,
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(screenSize.width * 0.02),
      ),
      child: Center(
        child: showLoading
            ? SizedBox(
                width: iconSize,
                height: iconSize,
                child: const CircularProgressIndicator(),
              )
            : Icon(
                showError ? Icons.broken_image : Icons.music_note,
                color: Colors.white,
                size: iconSize,
              ),
      ),
    );
  }

  Future<void> fetchUserAndFriendsRecentOnly() async {
    try {
      final username = widget.user.username;
      final recentlyListenedSongsList =
          await client.example.getRecentlyListenedUserAndFriends((username));
      _logger.i("username pre: $username");
      setState(() {
        fetchedSongs = recentlyListenedSongsList.map((item) {
          return {
            'title': item.songname,
            'artist': item.artist,
            'timestamp': item.timestamp,
            'username': item.username,
            'imageUri': item.imageUri,
            'listenID': item.id,
          };
        }).toList();
        _logger.i(
            "Got data! widget.username: $username; length: ${fetchedSongs.length}, ${recentlyListenedSongsList.length}");
        _isLoading = false;
      });
    } catch (e, stacktrace) {
      // Capture stack trace
      print('Error fetching recently listened songs: $e');
      print('Stack trace: $stacktrace'); // Print stack trace
      setState(() {
        _isLoading = false;
        _errorMessage = 'Failed to load songs.';
      });
    }
  }

  String formatTimestamp(DateTime timestamp) {
    final currentTime = DateTime.now();
    final today =
        DateTime(currentTime.year, currentTime.month, currentTime.day);
    final yesterday =
        DateTime(currentTime.year, currentTime.month, currentTime.day - 1);
    final date = DateTime(timestamp.year, timestamp.month, timestamp.day);

    String when;

    if (date == today) {
      // If it is Todays Date, show {Today}
      when = 'Today';
    } else if (date == yesterday) {
      // If the date is yesterdays date, show {Yesterday}
      when = 'Yesterday';
    } else {
      // Otherwise show the date in "MMM d" format e.g. {Mar 31, 2025 at 20:34}
      when = DateFormat.yMMMd().format(timestamp);
    }

    final time = DateFormat.Hm().format(timestamp);
    return '$when at $time';
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final cardWidth = screenSize.width * 0.9;
    final cardPadding = screenSize.width * 0.04;
    final titleFontSize = screenSize.width * 0.07;
    final subtitleFontSize = screenSize.width * 0.05;
    final timestampFontSize = screenSize.width * 0.045;
    final albumArtSize = screenSize.width * 0.6;

    return Scaffold(
      backgroundColor: const Color(0xFF54C6EB),
      appBar: AppBar(
        title: Text(
          'Recently Listened Songs',
          style: TextStyle(fontSize: screenSize.width * 0.06),
        ),
        backgroundColor: const Color(0xFF06D6A0),
        actions: [
          IconButton(
            icon: Icon(
              Icons.people,
              size: screenSize.width * 0.06,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FriendList(user: widget.user),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: widget.isConnected
            ? _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _errorMessage.isNotEmpty
                    ? Center(
                        child: Text(
                          _errorMessage,
                          style: TextStyle(fontSize: screenSize.width * 0.05),
                        ),
                      )
                    : fetchedSongs.isNotEmpty
                        ? CarouselSlider(
                            options: CarouselOptions(
                              height: screenSize.height * 0.9,
                              autoPlay: true,
                              autoPlayInterval: const Duration(seconds: 5),
                              enlargeCenterPage: true,
                              enableInfiniteScroll: true,
                              scrollDirection: Axis.vertical,
                              viewportFraction: 0.8,
                            ),
                            items: fetchedSongs.map((song) {
                              return FutureBuilder<List<Reaction>>(
                                future: client.example
                                    .getReactions(song['listenID']),
                                builder: (context, snapshot) {
                                  List<String> reactions = [];

                                  if (snapshot.hasData) {
                                    reactions = snapshot.data!
                                        .map((reaction) => reaction.reaction)
                                        .toList();
                                  }
                                  return Container(
                                    width: cardWidth,
                                    margin: EdgeInsets.symmetric(
                                      vertical: screenSize.height * 0.01,
                                    ),
                                    padding: EdgeInsets.all(cardPadding),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF8A89C0),
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black
                                              .withAlpha((0.8 * 255).toInt()),
                                          blurRadius: 10,
                                          spreadRadius: 2,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Text(
                                          song['username'] + " listened to",
                                          style: TextStyle(
                                            fontSize: subtitleFontSize,
                                            color: Colors.white70,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          song['title'],
                                          style: TextStyle(
                                            fontSize: titleFontSize,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(
                                          width: albumArtSize,
                                          height: albumArtSize,
                                          child: buildAlbumArt(
                                            song['imageUri'] != null
                                                ? song['imageUri'] as String
                                                : null,
                                            reactions,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const SizedBox(height: 4),
                                              Text(
                                                song['artist'],
                                                style: TextStyle(
                                                  fontSize: titleFontSize,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                maxLines: 4,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              Text(
                                                formatTimestamp(
                                                  song['timestamp'] != null
                                                      ? song['timestamp']
                                                          as DateTime
                                                      : DateTime.now(),
                                                ),
                                                style: TextStyle(
                                                  fontSize: timestampFontSize,
                                                  color: Colors.white70,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                        ),
                                        ClipRect(
                                          child: SizedBox(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color:
                                                      const Color(0xFF048A81),
                                                ),
                                                color: const Color(0xFF048A81),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  TextButton(
                                                    style: TextButton.styleFrom(
                                                      textStyle: TextStyle(
                                                        height: 1.2,
                                                        fontFamily: 'Dubai',
                                                        fontSize:
                                                            screenSize.width *
                                                                0.08,
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                    onPressed: () async {
                                                      await Vibration.vibrate(
                                                          duration: 100);
                                                      client.example
                                                          .addReaction(
                                                        '😀',
                                                        widget.user.username,
                                                        song['listenID'],
                                                        DateTime.now(),
                                                      );
                                                    },
                                                    child: const Text('😀'),
                                                  ),
                                                  TextButton(
                                                    style: TextButton.styleFrom(
                                                      textStyle: TextStyle(
                                                        height: 1.2,
                                                        fontFamily: 'Dubai',
                                                        fontSize:
                                                            screenSize.width *
                                                                0.08,
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                    onPressed: () async {
                                                      await Vibration.vibrate(
                                                          duration: 100);
                                                      client.example
                                                          .addReaction(
                                                        '❤️',
                                                        widget.user.username,
                                                        song['listenID'],
                                                        DateTime.now(),
                                                      );
                                                    },
                                                    child: const Text('❤️'),
                                                  ),
                                                  TextButton(
                                                    style: TextButton.styleFrom(
                                                      foregroundColor:
                                                          Colors.white,
                                                      textStyle: TextStyle(
                                                        height: 1.2,
                                                        fontFamily: 'Dubai',
                                                        fontSize:
                                                            screenSize.width *
                                                                0.08,
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                    onPressed: () async {
                                                      await Vibration.vibrate(
                                                          duration: 100);
                                                      showModalBottomSheet(
                                                        context: context,
                                                        builder: (context) {
                                                          return SizedBox(
                                                            height: screenSize
                                                                    .height *
                                                                0.3,
                                                            child: EmojiPicker(
                                                              onEmojiSelected:
                                                                  (category,
                                                                      emoji) {
                                                                setState(() {
                                                                  selectedEmoji =
                                                                      emoji
                                                                          .emoji;
                                                                  client.example
                                                                      .addReaction(
                                                                    selectedEmoji,
                                                                    widget.user
                                                                        .username,
                                                                    song[
                                                                        'listenID'],
                                                                    DateTime
                                                                        .now(),
                                                                  );
                                                                });
                                                                Navigator.pop(
                                                                    context);
                                                              },
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                    child: Text(
                                                      '+',
                                                      style: TextStyle(
                                                        fontSize:
                                                            screenSize.width *
                                                                0.08,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            }).toList(),
                          )
                        : const Center(child: CircularProgressIndicator())
            : Center(
                child: Text(
                  'Please connect to Spotify to see your recently played songs',
                  style: TextStyle(fontSize: screenSize.width * 0.05),
                ),
              ),
      ),
      bottomNavigationBar: bottomBar(user: widget.user),
    );
  }
}
