import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'data/api_provider.dart';
import 'model/populer_movies.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Popular Movies',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final ApiProvider apiProvider = ApiProvider();
  late Future<PopularMovies> popularMovies;

  final String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  @override
  void initState() {
    popularMovies = apiProvider.getPopulerMovies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movies App')),
      body: FutureBuilder<PopularMovies>(
        future: popularMovies,
        builder: (BuildContext context, AsyncSnapshot<PopularMovies> snapshot) {
          if (snapshot.hasData) {
            final List<Results> movies = snapshot.data?.results ?? <Results>[];

            return ListView.builder(
              itemCount: movies.length,
              itemBuilder: (BuildContext context, int index) {
                final Results movie = movies[index];

                return moviesItem(
                  poster: '$imageBaseUrl${movie.posterPath ?? ''}',
                  title: '${movie.title ?? '-'}',
                  date: '${movie.releaseDate ?? '-'}',
                  voteAverage: '${movie.voteAverage ?? '-'}',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => MovieDetail(movie: movie),
                      ),
                    );
                  },
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Widget moviesItem({
    required String poster,
    required String title,
    required String date,
    required String voteAverage,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(10),
        child: Card(
          child: Container(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 120,
                  child: CachedNetworkImage(imageUrl: poster),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(top: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: <Widget>[
                            const Icon(Icons.calendar_today, size: 12),
                            const SizedBox(width: 5),
                            Text(date),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: <Widget>[
                            const Icon(Icons.star, size: 12),
                            const SizedBox(width: 5),
                            Text(voteAverage),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MovieDetail extends StatelessWidget {
  final Results movie;

  const MovieDetail({Key? key, required this.movie}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title ?? '-')),
      body: Container(child: Text(movie.overview ?? '-')),
    );
  }
}
