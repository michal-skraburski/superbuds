import "package:spotify_sdk/spotify_sdk.dart";

class APIManager {
  static final APIManager _instance = APIManager._internal();
  static final spotifyApi = 'https://api.spotify.com/v1';
  factory APIManager() {
    return _instance;
  }

  APIManager._internal();
}
