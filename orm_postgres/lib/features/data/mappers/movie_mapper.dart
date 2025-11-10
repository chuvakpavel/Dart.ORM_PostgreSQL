import 'package:drift/drift.dart' show Value;
import '../../../../database/app_database.dart';
import '../../domain/entities/movie.dart';

extension MovieLocalExtension on MovieLocal {
  MovieEntity toModel() {
    return MovieEntity(
      id: id,
      title: title,
      year: year,
      actors: actors,
      genres: genres,
      extract: extract,
      thumbnail: thumbnail,
      rating: rating,
    );
  }
}

extension MovieCompanionModelExtension on MovieCompanionModel {
  MovieLocalCompanion toLocal() {
    return MovieLocalCompanion(
      id: Value.absentIfNull(id),
      title: Value.absentIfNull(title),
      year: Value.absentIfNull(year),
      actors: Value.absentIfNull(actors),
      genres: Value.absentIfNull(genres),
      extract: Value.absentIfNull(extract),
      thumbnail: Value.absentIfNull(thumbnail),
      rating: Value.absentIfNull(rating),
    );
  }
}

extension MovieModelExtension on MovieEntity {
  MovieLocalCompanion toLocal() {
    return MovieLocalCompanion(
      id: Value.absentIfNull(id),
      title: Value(title),
      year: Value(year),
      actors: Value(actors),
      genres: Value(genres),
      extract: Value(extract),
      thumbnail: Value(thumbnail),
      rating: Value(rating),
    );
  }
}