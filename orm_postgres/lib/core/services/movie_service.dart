import '../../features/domain/entities/movie.dart';
import '../../features/domain/repositories/movie_repository.dart';

class MovieService {
  final MovieRepository _movieRepository;

  const MovieService({
    required MovieRepository movieRepository,
  }) : _movieRepository = movieRepository;

  Future<List<MovieEntity>> getAllMovies() => _movieRepository.getAllMovies();

  Future<void> deleteMovie(int id) => _movieRepository.deleteMovie(id);

  Future<void> insertMovie(MovieEntity movie) => _movieRepository.insertMovie(movie);

  Future<void> updateMovie(int movieId, MovieCompanionModel movie) => _movieRepository.updateMovie(movieId, movie);

}