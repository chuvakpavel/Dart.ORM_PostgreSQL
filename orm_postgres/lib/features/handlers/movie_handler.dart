import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../../core/exceptions/data_not_found_exception.dart';
import '../../core/services/movie_service.dart';
import '../domain/entities/movie.dart';

class MoviesHandler {
  const MoviesHandler({
    required MovieService movieService,
  }) : _movieService = movieService;

  final MovieService _movieService;

  Router get router {
    final router = Router();

    router.get('/', _getAllMovies);
    router.post('/', _createMovie);
    router.put('/<id>', _updateMovie);
    router.delete('/<id>', _deleteMovie);

    return router;
  }

  Future<Response> _getAllMovies(Request request) async {
    try {
      final movies = await _movieService.getAllMovies();
      return Response.ok(
        jsonEncode(movies.map((movie) => movie.toJson()).toList()),
        headers: {'Content-Type': 'application/json'},
      );
    } on DataNotFoundException catch (e) {
      return Response.notFound(
        jsonEncode({'error': e.message}),
        headers: {'Content-Type': 'application/json'},
      );
    } on Object catch (_, _) {
      return Response.internalServerError(
        body: jsonEncode({'error': 'Internal server error'}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  }

  Future<Response> _updateMovie(Request request, String id) async {
    try {
      final payload = await request.readAsString();
      final json = jsonDecode(payload) as Map<String, dynamic>;

      final movie = MovieCompanionModel.fromJson(json);
      await _movieService.updateMovie(int.parse(id), movie);

      return Response.ok(jsonEncode({'status': 'updated'}));
    } on DataNotFoundException catch (e) {
      return Response.notFound(
        jsonEncode({'error': e.message}),
        headers: {'Content-Type': 'application/json'},
      );
    } on Object catch (e, st) {
      print(st);
      return Response.internalServerError(
        body: jsonEncode({'error': 'Internal server error'}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  }

  Future<Response> _deleteMovie(Request request, String id) async {
    try {
      await _movieService.deleteMovie(int.parse(id));
      return Response.ok(jsonEncode({'status': 'deleted'}));
    } on DataNotFoundException catch (e) {
      return Response.notFound(
        jsonEncode({'error': e.message}),
        headers: {'Content-Type': 'application/json'},
      );
    } on Object catch (_, _) {
      return Response.internalServerError(
        body: jsonEncode({'error': 'Failed to delete movie'}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  }

  Future<Response> _createMovie(Request request) async {
    try {
      final payload = await request.readAsString();
      final json = jsonDecode(payload) as Map<String, dynamic>;

      final movie = MovieEntity.fromJson(json);
      await _movieService.insertMovie(movie);
      return Response(201, body: jsonEncode({'status': 'created'}));
    } on Object catch (e, _) {
      return Response.internalServerError(
        body: jsonEncode({'error': e.toString()}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  }

}