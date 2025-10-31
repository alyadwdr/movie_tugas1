import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../widgets/movie_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List poster untuk Now Playing 
    final List<String> nowPlayingPosters = [
      'assets/images/moving.jpeg',
      'assets/images/aliceinborderland.jpeg',
      'assets/images/sweethome.jpeg',
      'assets/images/strangersfromhell.jpeg',
      'assets/images/mantis.jpeg',
    ];

    // Judul Film
    final List<String> nowPlayingTitles = [
      'Moving',
      'Alice in Borderland',
      'Sweet Home',
      'Strangers From Hell',
      'Mantis',
    ];

    // Rating
    final List<double> nowPlayingRatings = [
      8.9,
      8.7,
      8.5,
      8.8,
      8.6,
    ];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Now Playing Section
          Container(
            color: const Color(0xFF1A1A1A),
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    'Now Playing',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                CarouselSlider.builder(
                  itemCount: nowPlayingPosters.length,
                  options: CarouselOptions(
                    height: 350,
                    enlargeCenterPage: true,
                    autoPlay: true,
                    aspectRatio: 16 / 9,
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enableInfiniteScroll: true,
                    autoPlayAnimationDuration: const Duration(milliseconds: 800),
                    viewportFraction: 0.8,
                  ),
                  itemBuilder: (context, index, realIndex) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                          image: AssetImage(nowPlayingPosters[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.7),
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Judul Film
                              Text(
                                nowPlayingTitles[index],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 4),
                                  // Rating
                                  Text(
                                    '${nowPlayingRatings[index]}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // MovieList
          MovieList(
            title: 'Trending',
            posters: const [
              'assets/images/aliceinborderland.jpeg',
              'assets/images/2521.jpeg',
              'assets/images/startup.jpeg',
              'assets/images/sweethome.jpeg',
              'assets/images/traumacode.jpeg',
              'assets/images/weakhero.jpeg',
              'assets/images/studygroup.jpeg',
            ],
            movieTitles: const [
              'Alice in Borderland',
              'Twenty Five Twenty One',
              'Start-Up',
              'Sweet Home',
              'Trauma Code: Heroes on Call',
              'Weak Hero Class 1',
              'Study Group',
            ],
          ),
          MovieList(
            title: 'Popular',
            posters: const [
              'assets/images/theuncannycounter.jpeg',
              'assets/images/mantis.jpeg',
              'assets/images/moving.jpeg',
              'assets/images/ninepuzzles.jpeg',
              'assets/images/2521.jpeg',
              'assets/images/mouse.jpeg',
              'assets/images/aliceinborderland.jpeg',
            ],
            movieTitles: const [
              'The Uncanny Counter',
              'Mantis',
              'Moving',
              'Nine Puzzles',
              'Twenty Five Twenty One',
              'Mouse',
              'Alice in Borderland',
            ],
          ),
          MovieList(
            title: 'Top Rated',
            posters: const [
              'assets/images/moving.jpeg',
              'assets/images/aliceinborderland.jpeg',
              'assets/images/mouse.jpeg',
              'assets/images/movetoheaven.jpeg',
              'assets/images/ninepuzzles.jpeg',
              'assets/images/ourunwrittenseoul.jpeg',
              'assets/images/weakhero.jpeg',
            ],
            movieTitles: const [
              'Moving',
              'Alice in Borderland',
              'Mouse',
              'Move to Heaven',
              'Nine Puzzles',
              'Our Unwritten Seoul',
              'Weak Hero Class 1',
            ],
          ),
        ],
      ),
    );
  }
}