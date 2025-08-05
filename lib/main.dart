import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'network/dio_client.dart';
import 'network/movie_api_service.dart';
import 'providers/movie_provider.dart';
import 'screens/home_screen.dart';

void main() {
  final dio = DioClient.dio;
  final apiService = MovieApiService(dio);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MovieProvider(apiService)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MovieDB App',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomeScreen(),
    );
  }
}
