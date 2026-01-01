import 'package:flutter/material.dart';


class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.movie});

  final Map movie;
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                  movie['backdrop_path'] != null
                      ? "https://image.tmdb.org/t/p/w500" +
                            movie["backdrop_path"]
                      : "https://t3.ftcdn.net/jpg/04/62/93/66/360_F_462936689_BpEEwPgdRKZbW6ufEze20L6PrBWnYmX7.jpg",
                  width: double.infinity,
                  height: 400,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 20,
                  left: 10,
                  child: CircleAvatar(
                    radius: 25,
                    child: IconButton(
                      iconSize: 20,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(
                    movie['title'],
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Release Date : ' + '${movie['release_date']}',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Rating : ' + '${movie['vote_average'].toString()}',
                    style: TextStyle(
                      fontSize: 14,
                      color: movie['vote_average'] > 7
                          ? Colors.green
                          : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(Icons.share),
                      Icon(Icons.favorite_border),
                      Icon(Icons.download),
                    ],
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  ),
                  Text(
                    movie['overview'],
                    textAlign: TextAlign.justify,
                    style: TextStyle(height: 1.5),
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
