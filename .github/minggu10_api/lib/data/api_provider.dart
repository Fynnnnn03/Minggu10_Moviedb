import 'dart:convert';
import 'package:http/http.dart' show Client, Response;
import 'package:minggu10_api/model/populer_movies.dart';

class ApiProvider {
  String apiKey = '0fc5740199faa752da813c8c97f659e8';
  String baseUrl = 'https://api.themoviedb.org/3';

  Client client = Client();

  Future<PopularMovies> getPopulerMovies() async {
    Response response = await client.get(
      Uri.parse('$baseUrl/movie/popular?api_key=$apiKey'),
    );
    if (response.statusCode == 200) {
      return PopularMovies.fromJson(json.decode(response.body));
    } else {
      throw Exception(
        'Failed to load popular movies. Status: ${response.statusCode}. Body: ${response.body}',
      );
    }
  }
}
