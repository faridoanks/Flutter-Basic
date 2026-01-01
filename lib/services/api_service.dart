import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static Future<List?> fetchMovies() async {
    final url = Uri.parse(
      "https://api.themoviedb.org/3/movie/popular?api_key=788e936b5d87d860c86b5266ffede2d6",
    );
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        print("Fetch data was succeed");
        print(response.body);
        var data = jsonDecode(response.body);
        return data['results'];
      }
    } catch (e) {
      print(e);
      return [];
    }
    return null;
  }

  static Future<List?> searchMovies(String query) async {
    final dynamic uri =
        "https://api.themoviedb.org/3/search/movie?api_key=788e936b5d87d860c86b5266ffede2d6&query=$query"
            .trim();

    try {
      final respons = await http.get(Uri.parse(uri));
      print(respons.body);
      if (respons.statusCode == 200) {
        var data = jsonDecode(respons.body);
        return data['results'];
      }
    } catch (e) {
      print(e);
      return [];
    }
    return null;
  }
}
