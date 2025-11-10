import 'dart:io';

import 'package:orm_postgres/di/app_dependencies.dart';
import 'package:orm_postgres/server.dart';

void main(List<String> args) async {
  final dependencies = await AppDependencies.create();

  final server = AppServer(
    moviesHandler: dependencies.moviesHandler,
  );

  final port = int.tryParse(Platform.environment['PORT'] ?? '') ?? 8080;
  await server.start(port: port);
}
