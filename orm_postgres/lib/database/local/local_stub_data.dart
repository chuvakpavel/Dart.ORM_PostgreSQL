import 'dart:convert';
import 'dart:io';

import 'package:orm_postgres/features/domain/entities/movie.dart';

class LocalStubData {
  final String filePath;

  LocalStubData({required this.filePath});

  Future<List<MovieEntity>> getMovies() async {
    final file = File(filePath);
    if (!file.existsSync()) {
      throw Exception('File not found: $filePath');
    }
    final content = await file.readAsString();
    final List<dynamic> movies = jsonDecode(content);
    return movies.map((m) => MovieEntity.fromJson(m)).toList();
  }
}
