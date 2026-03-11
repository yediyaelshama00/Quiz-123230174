import 'package:flutter/material.dart';
import '../models/movie_model.dart';

class MovieDetailPage extends StatelessWidget {
  final MovieModel movie;
  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Movie Details',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Poster Film
            Image.network(
              movie.imgUrl,
              width: double.infinity,
              height: 450,
              fit: BoxFit.contain,
              // bisa juga BoxFit.cover, tapi nanti bisa ada bagian yang terpotong
              // atau pakai BoxFit.fill, tapi nanti bisa jadi gambar terlihat stretch
              // atau pakai BoxFit.fitwidth, tapi nanti bisa ada bagian atas bawah yang kosong dan bagian height bisa dikosongin agar fleksibel

              // Iseng, nambahin placeholder jika gambar gagal load
              errorBuilder: (context, error, stackTrace) => Container(
                width: double.infinity,
                height: 450,
                color: Colors.grey[300],
                child: const Icon(
                  Icons.broken_image,
                  size: 50,
                  color: Colors.grey,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. Judul & Tahun
                  Text(
                    "${movie.title} (${movie.year})",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // 3. Sutradara
                  Text(
                    "Directed by ${movie.director}",
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 12),

                  // 4. Sinopsis
                  Text(
                    movie.synopsis,
                    style: const TextStyle(fontSize: 14, height: 1.4),
                    textAlign:
                        TextAlign.justify, // justify agar teks rata kanan kiri
                  ),
                  const SizedBox(height: 15),

                  // 5. Genre & Cast
                  Text(
                    "Genre: ${movie.genre}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Casts: ${movie.casts.join(", ")}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 6. Rating
                  Center(
                    child: Column(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 40),
                        const SizedBox(height: 5),
                        Text(
                          "Rated ${movie.rating}/10",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),

                  // 7. Tombol Wikipedia
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Logika untuk buka web ntar disini
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE0E0E0),
                        foregroundColor: Colors
                            .black, // foreground digunakan memberi warna teks
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      child: const Text("Go to Wikipedia"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
