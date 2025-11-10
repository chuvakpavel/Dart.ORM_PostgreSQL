import 'package:orm_postgres/features/data/mappers/movie_mapper.dart';

import '../../../../database/dao/movie_dao.dart';
import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieDao _movieDao;

  const MovieRepositoryImpl({
    required MovieDao movieDao,
  }) : _movieDao = movieDao;

  @override
  Future<List<MovieEntity>> getAllMovies() async {
    final movies = await _movieDao.getAllMovies();
    return movies.map((local) => local.toModel()).toList();
  }

  @override
  Future<void> deleteMovie(int id) => _movieDao.deleteMovieById(id);

  @override
  Future<void> insertMovie(movie) => _movieDao.createMovie(movie.toLocal());

  @override
  Future<void> updateMovie(int movieId, MovieCompanionModel movie) => _movieDao.updateMovie(movieId, movie.toLocal());

}