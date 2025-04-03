import 'package:flutter/material.dart';
import 'package:superbuds_flutter/main.dart';
import 'package:superbuds_flutter/spotify_page.dart';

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

class _SpotifyLoginPageState extends State<SpotifyLoginPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 16),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                //Handle login logic here
                print('Username: ${usernameController.text}');
                print('Password: ${passwordController.text}');
                client.example.getUserByUsername(usernameController.text).then((value) {
                    if (context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SpotifyWidgetHome(user: value),
                        ),
                      );
                    }
                }).catchError((error) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Login failed: $error'),
                      ),
                    ); 
                  }
                });

              },
              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
