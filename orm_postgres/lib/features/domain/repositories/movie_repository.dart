import '../entities/movie.dart';

abstract interface class MovieRepository {
  Future<List<MovieEntity>> getAllMovies();

  Future<void> deleteMovie(int id);

  Future<void> insertMovie(MovieEntity movie);

  Future<void> updateMovie(int movieId, MovieCompanionModel movie);
}