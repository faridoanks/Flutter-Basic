import 'package:flutter/material.dart';
import 'package:movieapp/pages/detail_page.dart';

class MovieCard extends StatelessWidget {
  final dynamic film;
  MovieCard({super.key, required this.film});
  @override
  Widget build(BuildContext context) {
    final dynamic gambar = film["poster_path"] != null
        ? "https://image.tmdb.org/t/p/w500" + film["poster_path"]
        : "https://t3.ftcdn.net/jpg/04/62/93/66/360_F_462936689_BpEEwPgdRKZbW6ufEze20L6PrBWnYmX7.jpg";
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(movie: film)),
        );
      },
      child: Stack(
        children: [
          Hero(
            child: Image.network(gambar, fit: BoxFit.cover),
            tag: film['id'],
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              child: Text(
                '${film['vote_average'].toString()}',
                style: TextStyle(color: Colors.white),
              ),
              padding: EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: film['vote_average'] > 7
                    ? Colors.green.withValues(alpha: 0.8)
                    : Colors.red.withValues(alpha: 8),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
