import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MovieProvider>(context);
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("MovieDB App"),
        actions: [
          IconButton(icon: const Icon(Icons.play_arrow), onPressed: provider.fetchNowPlaying),
          IconButton(icon: const Icon(Icons.star), onPressed: provider.fetchPopular),
          IconButton(icon: const Icon(Icons.trending_up), onPressed: provider.fetchTrending),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Search movies or keywords...",
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => provider.searchMovies(controller.text.trim()),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                    onPressed: () => provider.searchMovies(controller.text.trim()),
                    child: const Text("Movie")),
                const SizedBox(width: 4),
                ElevatedButton(
                    onPressed: () => provider.searchKeywords(controller.text.trim()),
                    child: const Text("Keyword")),
              ],
            ),
          ),
          Expanded(
            child: provider.keywords.isNotEmpty
                ? ListView.builder(
                    itemCount: provider.keywords.length,
                    itemBuilder: (_, index) {
                      final keyword = provider.keywords[index];
                      return ListTile(
                        title: Text(keyword.name),
                        subtitle: Text("ID: ${keyword.id}"),
                      );
                    },
                  )
                : ListView.builder(
                    itemCount: provider.movies.length,
                    itemBuilder: (_, index) {
                      final movie = provider.movies[index];
                      return ListTile(
                        leading: movie.posterPath != null
                            ? Image.network(
                                'https://image.tmdb.org/t/p/w92${movie.posterPath}',
                                fit: BoxFit.cover,
                              )
                            : const Icon(Icons.movie),
                        title: Text(movie.title),
                        subtitle: Text(movie.releaseDate ?? ""),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
