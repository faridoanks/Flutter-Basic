import 'package:flutter/material.dart';
import 'package:movieapp/widgets/movie_card.dart';
import 'package:movieapp/services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController textEditingController = TextEditingController();
  List movies = [];
  bool isLoading = true;

  Future<void> getMovies() async {
    setState(() {
      isLoading = true;
    });

    List? fetchResults = await ApiService.fetchMovies();

    setState(() {
      movies = fetchResults!;
      isLoading = false;
    });
  }

  Future<void> searchMovies(String query) async {
    setState(() {
      isLoading = true;
    });

    List? searchResults = await ApiService.searchMovies(query);

    setState(() {
      movies = searchResults ?? [];
      isLoading = false;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    getMovies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: TextField(
            controller: textEditingController,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: () async {
                  textEditingController.clear();
                  setState(() {
                    isLoading = true;
                  });
                  await Future.delayed(Duration(seconds: 1));
                  getMovies();
                },
                icon: Icon(Icons.clear),
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              hintText: "Search your favourite film....",
            ),
            onSubmitted: (value) async {
              if (value.isEmpty) {
                setState(() {
                  isLoading = true;
                });
                await Future.delayed(Duration(seconds: 1), () {});
                getMovies();
              } else {
                searchMovies(value);
              }
              ;
            },
          ),
        ),
        body: Center(

          child: RefreshIndicator(
            onRefresh: getMovies,
            child: isLoading
                ? CircularProgressIndicator()
                : GridView.builder(
                  padding: EdgeInsetsDirectional.only(top: 8.0),
                    itemCount: movies.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 2 / 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      return MovieCard(film: movies[index]);
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
