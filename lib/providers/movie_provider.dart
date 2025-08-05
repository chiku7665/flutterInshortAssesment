import 'package:flutter/foundation.dart';
import '../network/movie_api_service.dart';
import '../models/movie_model.dart';
import '../models/keyword_model.dart';

class MovieProvider extends ChangeNotifier {
  final MovieApiService apiService;

  MovieProvider(this.apiService);

  List<Movie> movies = [];
  List<Keyword> keywords = [];

  Future<void> fetchNowPlaying() async {
    final res = await apiService.getNowPlaying();
    movies = res.results;
    keywords = [];
    notifyListeners();
  }

  Future<void> fetchPopular() async {
    final res = await apiService.getPopularMovies();
    movies = res.results;
    keywords = [];
    notifyListeners();
  }

  Future<void> fetchTrending() async {
    final res = await apiService.getTrendingMovies();
    movies = res.results;
    keywords = [];
    notifyListeners();
  }

  Future<void> searchMovies(String query) async {
    final res = await apiService.searchMovies(query);
    movies = res.results;
    keywords = [];
    notifyListeners();
  }

  Future<void> searchKeywords(String query) async {
    final res = await apiService.searchKeywords(query);
    keywords = res.results;
    movies = [];
    notifyListeners();
  }
}
