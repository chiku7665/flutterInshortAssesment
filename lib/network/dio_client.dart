import 'package:dio/dio.dart';
import 'curl_interceptor.dart'; // 👈 import your interceptor

class DioClient {
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://api.themoviedb.org/3',
    headers: {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJkNzUzNWZmZDcxZTY0MGYwODRlMTE0YmQwMzgwM2Q4NiIsIm5iZiI6MTY1MTMxNzI3My43MjQsInN1YiI6IjYyNmQxYTE5N2NmZmRhMzFkYWQyYzI2MCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.jOihjexMuOo87AXvctfJ60iJ63MM9Gy1Qn4N7PmeJE8',
      'accept': 'application/json',
    },
  ))
    ..interceptors.add(CurlInterceptor()); // 👈 attach interceptor

  static Dio get dio => _dio;
}
