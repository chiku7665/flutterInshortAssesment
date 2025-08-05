import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

import '../models/movie_model.dart';
import '../models/keyword_model.dart';

part 'movie_api_service.g.dart';

@RestApi(baseUrl: "https://api.themoviedb.org/3")
abstract class MovieApiService {
  factory MovieApiService(Dio dio, {String baseUrl}) = _MovieApiService;

  @GET("/trending/movie/week")
  Future<MovieResponse> getTrendingMovies();

  @GET("/movie/now_playing")
  Future<MovieResponse> getNowPlaying();

  @GET("/movie/popular")
  Future<MovieResponse> getPopularMovies();

  @GET("/search/movie")
  Future<MovieResponse> searchMovies(@Query("query") String query);

  @GET("/search/keyword")
  Future<KeywordSearchResponse> searchKeywords(@Query("query") String query);
}

@JsonSerializable()
class MovieResponse {
  final int page;
  final List<Movie> results;

  @JsonKey(name: 'total_pages')
  final int totalPages;

  @JsonKey(name: 'total_results')
  final int totalResults;

  MovieResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MovieResponseToJson(this);
}
