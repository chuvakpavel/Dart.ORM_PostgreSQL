import 'package:drift/drift.dart';

import '../converters/converters.dart';

@DataClassName(
  'MovieLocal',
  companion: 'MovieLocalCompanion',
)
class MovieTable extends Table {

  @override
  String? get tableName => 'movies';

  IntColumn get id => integer().autoIncrement()();

  TextColumn get title => text()();

  IntColumn get year => integer()();

  TextColumn get actors => text().map(const ActorsConverter())();

  TextColumn get genres => text().map(const GenresConverter())();

  TextColumn get extract => text()();

  TextColumn get thumbnail => text()();

  RealColumn get rating => real()();
}