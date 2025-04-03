import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:superbuds_flutter/main.dart';
import 'package:superbuds_flutter/spotify_page.dart';
import 'package:spotify_sdk/spotify_sdk.dart';

import 'carousel.dart';

class SpotifyLoginApp extends StatelessWidget {
  const SpotifyLoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spotify Login',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SpotifyLoginPage(),
    );
  }
} 

class SpotifyLoginPage extends StatefulWidget {
  const SpotifyLoginPage({super.key});

  @override
  State<SpotifyLoginPage> createState() => _SpotifyLoginPageState();
}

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

class _SpotifyLoginPageState extends State<SpotifyLoginPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> connectToSpotifyRemote() async {
    try {
      setState(() {
      });
      var result = await SpotifySdk.connectToSpotifyRemote(
        clientId: dotenv.env['CLIENT_ID'].toString(),
        redirectUrl: dotenv.env['REDIRECT_URL'].toString(),
      );
      setStatus(result ? 'Connected to Spotify successfully' : 'Spotify connection failed');
    } on PlatformException catch (e) {
      setStatus('Error: ${e.code}', message: e.message);
    } on MissingPluginException {
      setStatus('Error: Not implemented');
    } finally {
      setState(() {
      });
    }
  }

  void setStatus(String code, {String? message}) {
    var text = message ?? '';
    _logger.i('$code$text');
  }

  Future<String> getAccessToken() async {
    try {
      var authenticationToken = await SpotifySdk.getAccessToken(
        clientId: dotenv.env['CLIENT_ID'].toString(),
        redirectUrl: dotenv.env['REDIRECT_URL'].toString(),
        scope: 'app-remote-control, '
            'user-modify-playback-state, '
            'playlist-read-private, '
            'playlist-modify-public, '
            'user-read-currently-playing',
      );
      setStatus('Got access token successfully');
      return authenticationToken;
    } on PlatformException catch (e) {
      setStatus('Error: ${e.code}', message: e.message);
      return Future.error('${e.code}: ${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF06D6A0),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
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
                    "Login to SuperBuds!",
                    style: GoogleFonts.kanit(
                        fontSize: 30
                    )),
              ),
            ),
            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                labelText: 'Username',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 16),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                try {
                  print('Username: ${usernameController.text}');
                  print('Password: ${passwordController.text}');

                  var user = await client.example.getUserByUsername(usernameController.text);

                  if (context.mounted) {

                    await getAccessToken();
                    await connectToSpotifyRemote();

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CarouselPage(
                          user: user,
                          isConnected: true,
                          playerStateStream: SpotifySdk.subscribePlayerState(),
                        ),
                      ),
                    );
                  }
                } catch (error) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Login failed: $error'),
                      ),
                    );
                  }
                }
              },
              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
