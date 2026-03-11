import 'package:flutter/material.dart';
import 'movie_detail_page.dart';
import '../models/movie_model.dart';
import 'add_to_list.dart';

class MovieListPage extends StatelessWidget {
  final String username;
  const MovieListPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea( 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri 
          children: [
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                "Welcome, $username!",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: movieList.length,
                itemBuilder: (context, index) {
                  final movie = movieList[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MovieDetailPage(movie: movie),
                        ),
                      );
                    },
                    child: Card(
                      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero, 
                        side: const BorderSide(color: Colors.black), 
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start, 
                          children: [
                            // Poster Movie
                            Image.network(
                              movie.imgUrl,
                              width: 90,
                              height: 110,
                              fit: BoxFit.cover,
                              // Placeholder jika gambar gagal load
                              errorBuilder: (context, error, stackTrace) => 
                                Container(width: 90, height: 110, color: Colors.grey),
                            ),
                            const SizedBox(width: 15),
                            // Info Movie
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${movie.title} (${movie.year})",
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    movie.genre,
                                    style: const TextStyle(color: Colors.grey),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      const Icon(Icons.star, color: Colors.orange, size: 20),
                                      const SizedBox(width: 5),
                                      Text(
                                        "${movie.rating}/10",
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Tombol Add to List (Bookmark)
                            const AddToListButton(),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}