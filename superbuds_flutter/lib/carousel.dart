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
            height: MediaQuery.of(context).size.height * 0.6,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            enlargeCenterPage: true,
            enableInfiniteScroll: true,
            scrollDirection: Axis.vertical,
            viewportFraction: 0.33,
          ),
          items: recentlyListenedSongs.map((song) {
            return Container(
              width: MediaQuery.of(context).size.width * 0.9,
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.7),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  song,
                  style: const TextStyle(
                    fontSize: 30,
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
