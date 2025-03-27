import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class CarouselPage extends StatelessWidget {
  const CarouselPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for recently listened songs (replace with Spotify SDK when available)
    final List<String> recentlyListenedSongs = [
      'Song 1 - Artist A',
      'Song 2 - Artist B',
      'Song 3 - Artist C',
      'Song 4 - Artist D',
      'Song 5 - Artist E',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recently Listened Songs'),
      ),
      body: Center(
        child: CarouselSlider(
          options: CarouselOptions(
            height: 200,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            enlargeCenterPage: true,
            enableInfiniteScroll: true,
            viewportFraction: 0.8,
          ),
          items: recentlyListenedSongs.map((song) {
            return Container(
              width: MediaQuery.of(context).size.width * 0.8,
              margin: const EdgeInsets.symmetric(horizontal: 8.0),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  song,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
