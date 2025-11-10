import 'package:drift/drift.dart';
import 'package:drift_postgres/drift_postgres.dart';
import 'package:postgres/postgres.dart' as pg;
import '../database/app_database.dart';
import '../database/dao/movie_dao.dart';
import '../features/data/repositories/movie_repository_impl.dart';
import '../features/domain/repositories/movie_repository.dart';
import '../features/handlers/movie_handler.dart';
import '../core/services/movie_service.dart';

class AppDependencies {
  final MoviesHandler moviesHandler;

  AppDependencies._({
    required this.moviesHandler,
  });

  static Future<AppDependencies> create() async {

    final QueryExecutor queryExecutor = PgDatabase(
      endpoint: pg.Endpoint(
        host: 'localhost',
        database: 'postgres',
        username: 'postgres',
        password: 'postgres',
      ),
      settings: const pg.ConnectionSettings(sslMode: pg.SslMode.disable),
    );
    final AppDatabase appDatabase = AppDatabase(executor: queryExecutor);

    final MovieDao movieDao = MovieDaoImpl(appDatabase);

    final MovieRepository movieRepository = MovieRepositoryImpl(movieDao: movieDao);

    final movieService = MovieService(movieRepository: movieRepository);

    final movieHandler = MoviesHandler(movieService: movieService);

    return AppDependencies._(
      moviesHandler: movieHandler,
    );
  }
}