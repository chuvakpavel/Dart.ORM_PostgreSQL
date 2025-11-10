import 'dart:developer' as developer;
import 'dart:io';

import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';

import 'features/handlers/movie_handler.dart';



class AppServer {
  const AppServer({
    required MoviesHandler moviesHandler,
  }) : _moviesHandler = moviesHandler;

  final MoviesHandler _moviesHandler;

  Response _rootHandler(Request req) {
    return Response.ok('Hello, World!\n');
  }

  Response _echoHandler(Request request) {
    final message = request.params['message'];
    return Response.ok('$message\n');
  }

  Handler get handler {
    final root = Router()
      ..get('/', _rootHandler)
      ..get('/echo/<message>', _echoHandler)
      ..mount('/movies', _moviesHandler.router.call);

    return const Pipeline().addMiddleware(logRequests()).addHandler(root.call);
  }

  Future<void> start({int port = 8080}) async {
    final ip = InternetAddress.anyIPv4;

    final server = await shelf_io.serve(handler, ip, port);
    developer.log('Server listening on port ${server.port}');
  }
}