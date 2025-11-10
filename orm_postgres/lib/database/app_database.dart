import 'package:drift/drift.dart';
import 'package:orm_postgres/database/local/local_stub_data.dart';
import 'package:orm_postgres/features/data/mappers/movie_mapper.dart';
import 'dao/movie_dao.dart';
import 'converters/converters.dart';
import 'tables/movie_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [MovieTable],
  daos: [MovieDaoImpl],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase({
    required QueryExecutor executor,
  }) : super(executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {

      final stubData = LocalStubData(filePath: 'assets/movies.json');

      final movies = await stubData.getMovies();

      await m.createAll();

      movies.map((m) async => await into(movieTable).insert(m.toLocal()));
    },
  );
}