import 'package:drift/drift.dart';

import '../../core/exceptions/data_not_found_exception.dart';
import '../app_database.dart';
import '../tables/movie_table.dart';

part 'movie_dao.g.dart';

abstract interface class MovieDao {
  Future<List<MovieLocal>> getAllMovies();

  Future<void> deleteMovieById(int id);

  Future<void> createMovie(MovieLocalCompanion movie);

  Future<void> updateMovie(int movieId, MovieLocalCompanion movie);
}

@DriftAccessor(tables: [MovieTable])
class MovieDaoImpl extends DatabaseAccessor<AppDatabase> with _$MovieDaoImplMixin implements MovieDao {
  MovieDaoImpl(super.attachedDatabase);

  @override
  Future<List<MovieLocal>> getAllMovies() async {
    try {
      final movies = await select(movieTable).get();
      return movies;
    } on Object catch (_, _) {
      throw Exception('Failed to fetch movies');
    }
  }

  @override
  Future<void> createMovie(MovieLocalCompanion movie) async {
    try {
      await into(movieTable).insert(movie);
    } on Object catch (e, _) {
      throw Exception('Failed to insert movie');
    }
  }

  @override
  Future<void> deleteMovieById(int id) async {
    try {
      final deleted = await (delete(movieTable)..where((table) => table.id.equals(id))).go();
      if (deleted == 0) {
        throw DataNotFoundException('No movie found with id $id');
      }
    } on DataNotFoundException {
      rethrow;
    } on Object catch (_, _) {
      throw Exception('Failed to delete movie');
    }
  }

  @override
  Future<void> updateMovie(int movieId, MovieLocalCompanion movie) async {
    try {
      final updated = await (update(movieTable)..where((table) => table.id.equals(movieId))).write(movie);
      if (updated == 0) {
        throw DataNotFoundException('No movie found with id $movieId');
      }
    } on DataNotFoundException {
      rethrow;
    } on Object catch (e, _) {
      throw Exception('Failed to update movie');
    }
  }
}