class MovieEntity {
  final int? id;
  final String title;
  final int year;
  final List<String> actors;
  final List<String> genres;
  final String extract;
  final String thumbnail;
  final double rating;

  const MovieEntity({
    required this.id,
    required this.title,
    required this.year,
    required this.actors,
    required this.genres,
    required this.extract,
    required this.thumbnail,
    required this.rating,
  });

  factory MovieEntity.fromJson(Map<String, dynamic> json) {
    return MovieEntity(
      id: json['id'] as int?,
      title: json['title'] as String,
      year: json['year'] as int,
      actors: (json['actors'] as List).cast<String>(),
      genres: (json['genres'] as List).cast<String>(),
      extract: json['extract'] as String,
      thumbnail: json['thumbnail'] as String,
      rating: json['rating'] as double,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'year': year,
      'actors': actors,
      'genres': genres,
      'extract': extract,
      'thumbnail': thumbnail,
      'rating': rating,
    };
  }

  MovieEntity copyWith({
    int? id,
    String? title,
    int? year,
    List<String>? actors,
    List<String>? genres,
    String? extract,
    String? thumbnail,
    double? rating,
  }) {
    return MovieEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      year: year ?? this.year,
      actors: actors ?? this.actors,
      genres: genres ?? this.genres,
      extract: extract ?? this.extract,
      thumbnail: thumbnail ?? this.thumbnail,
      rating: rating ?? this.rating,
    );
  }
}

class MovieCompanionModel {
  final int? id;
  final String? title;
  final int? year;
  final List<String>? actors;
  final List<String>? genres;
  final String? extract;
  final String? thumbnail;
  final double? rating;

  const MovieCompanionModel({
    this.id,
    this.title,
    this.year,
    this.actors,
    this.genres,
    this.extract,
    this.thumbnail,
    this.rating,
  });

  factory MovieCompanionModel.fromJson(Map<String, dynamic> json) {
    return MovieCompanionModel(
      id: json['id'] as int?,
      title: json['title'] as String,
      year: json['year'] as int,
      actors: (json['actors'] as List).cast<String>(),
      genres: (json['genres'] as List).cast<String>(),
      extract: json['extract'] as String,
      thumbnail: json['thumbnail'] as String,
      rating: json['rating'] as double,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'year': year,
      'actors': actors,
      'genres': genres,
      'extract': extract,
      'thumbnail': thumbnail,
      'rating': rating,
    };
  }
}