// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MovieTableTable extends MovieTable
    with TableInfo<$MovieTableTable, MovieLocal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovieTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> actors =
      GeneratedColumn<String>(
        'actors',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($MovieTableTable.$converteractors);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> genres =
      GeneratedColumn<String>(
        'genres',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($MovieTableTable.$convertergenres);
  static const VerificationMeta _extractMeta = const VerificationMeta(
    'extract',
  );
  @override
  late final GeneratedColumn<String> extract = GeneratedColumn<String>(
    'extract',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thumbnailMeta = const VerificationMeta(
    'thumbnail',
  );
  @override
  late final GeneratedColumn<String> thumbnail = GeneratedColumn<String>(
    'thumbnail',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    year,
    actors,
    genres,
    extract,
    thumbnail,
    rating,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movies';
  @override
  VerificationContext validateIntegrity(
    Insertable<MovieLocal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('extract')) {
      context.handle(
        _extractMeta,
        extract.isAcceptableOrUnknown(data['extract']!, _extractMeta),
      );
    } else if (isInserting) {
      context.missing(_extractMeta);
    }
    if (data.containsKey('thumbnail')) {
      context.handle(
        _thumbnailMeta,
        thumbnail.isAcceptableOrUnknown(data['thumbnail']!, _thumbnailMeta),
      );
    } else if (isInserting) {
      context.missing(_thumbnailMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MovieLocal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovieLocal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      actors: $MovieTableTable.$converteractors.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}actors'],
        )!,
      ),
      genres: $MovieTableTable.$convertergenres.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}genres'],
        )!,
      ),
      extract: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extract'],
      )!,
      thumbnail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      )!,
    );
  }

  @override
  $MovieTableTable createAlias(String alias) {
    return $MovieTableTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converteractors =
      const ActorsConverter();
  static TypeConverter<List<String>, String> $convertergenres =
      const GenresConverter();
}

class MovieLocal extends DataClass implements Insertable<MovieLocal> {
  final int id;
  final String title;
  final int year;
  final List<String> actors;
  final List<String> genres;
  final String extract;
  final String thumbnail;
  final double rating;
  const MovieLocal({
    required this.id,
    required this.title,
    required this.year,
    required this.actors,
    required this.genres,
    required this.extract,
    required this.thumbnail,
    required this.rating,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['year'] = Variable<int>(year);
    {
      map['actors'] = Variable<String>(
        $MovieTableTable.$converteractors.toSql(actors),
      );
    }
    {
      map['genres'] = Variable<String>(
        $MovieTableTable.$convertergenres.toSql(genres),
      );
    }
    map['extract'] = Variable<String>(extract);
    map['thumbnail'] = Variable<String>(thumbnail);
    map['rating'] = Variable<double>(rating);
    return map;
  }

  MovieLocalCompanion toCompanion(bool nullToAbsent) {
    return MovieLocalCompanion(
      id: Value(id),
      title: Value(title),
      year: Value(year),
      actors: Value(actors),
      genres: Value(genres),
      extract: Value(extract),
      thumbnail: Value(thumbnail),
      rating: Value(rating),
    );
  }

  factory MovieLocal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovieLocal(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      year: serializer.fromJson<int>(json['year']),
      actors: serializer.fromJson<List<String>>(json['actors']),
      genres: serializer.fromJson<List<String>>(json['genres']),
      extract: serializer.fromJson<String>(json['extract']),
      thumbnail: serializer.fromJson<String>(json['thumbnail']),
      rating: serializer.fromJson<double>(json['rating']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'year': serializer.toJson<int>(year),
      'actors': serializer.toJson<List<String>>(actors),
      'genres': serializer.toJson<List<String>>(genres),
      'extract': serializer.toJson<String>(extract),
      'thumbnail': serializer.toJson<String>(thumbnail),
      'rating': serializer.toJson<double>(rating),
    };
  }

  MovieLocal copyWith({
    int? id,
    String? title,
    int? year,
    List<String>? actors,
    List<String>? genres,
    String? extract,
    String? thumbnail,
    double? rating,
  }) => MovieLocal(
    id: id ?? this.id,
    title: title ?? this.title,
    year: year ?? this.year,
    actors: actors ?? this.actors,
    genres: genres ?? this.genres,
    extract: extract ?? this.extract,
    thumbnail: thumbnail ?? this.thumbnail,
    rating: rating ?? this.rating,
  );
  MovieLocal copyWithCompanion(MovieLocalCompanion data) {
    return MovieLocal(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      year: data.year.present ? data.year.value : this.year,
      actors: data.actors.present ? data.actors.value : this.actors,
      genres: data.genres.present ? data.genres.value : this.genres,
      extract: data.extract.present ? data.extract.value : this.extract,
      thumbnail: data.thumbnail.present ? data.thumbnail.value : this.thumbnail,
      rating: data.rating.present ? data.rating.value : this.rating,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovieLocal(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('year: $year, ')
          ..write('actors: $actors, ')
          ..write('genres: $genres, ')
          ..write('extract: $extract, ')
          ..write('thumbnail: $thumbnail, ')
          ..write('rating: $rating')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, year, actors, genres, extract, thumbnail, rating);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovieLocal &&
          other.id == this.id &&
          other.title == this.title &&
          other.year == this.year &&
          other.actors == this.actors &&
          other.genres == this.genres &&
          other.extract == this.extract &&
          other.thumbnail == this.thumbnail &&
          other.rating == this.rating);
}

class MovieLocalCompanion extends UpdateCompanion<MovieLocal> {
  final Value<int> id;
  final Value<String> title;
  final Value<int> year;
  final Value<List<String>> actors;
  final Value<List<String>> genres;
  final Value<String> extract;
  final Value<String> thumbnail;
  final Value<double> rating;
  const MovieLocalCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.year = const Value.absent(),
    this.actors = const Value.absent(),
    this.genres = const Value.absent(),
    this.extract = const Value.absent(),
    this.thumbnail = const Value.absent(),
    this.rating = const Value.absent(),
  });
  MovieLocalCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required int year,
    required List<String> actors,
    required List<String> genres,
    required String extract,
    required String thumbnail,
    required double rating,
  }) : title = Value(title),
       year = Value(year),
       actors = Value(actors),
       genres = Value(genres),
       extract = Value(extract),
       thumbnail = Value(thumbnail),
       rating = Value(rating);
  static Insertable<MovieLocal> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? year,
    Expression<String>? actors,
    Expression<String>? genres,
    Expression<String>? extract,
    Expression<String>? thumbnail,
    Expression<double>? rating,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (year != null) 'year': year,
      if (actors != null) 'actors': actors,
      if (genres != null) 'genres': genres,
      if (extract != null) 'extract': extract,
      if (thumbnail != null) 'thumbnail': thumbnail,
      if (rating != null) 'rating': rating,
    });
  }

  MovieLocalCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<int>? year,
    Value<List<String>>? actors,
    Value<List<String>>? genres,
    Value<String>? extract,
    Value<String>? thumbnail,
    Value<double>? rating,
  }) {
    return MovieLocalCompanion(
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (actors.present) {
      map['actors'] = Variable<String>(
        $MovieTableTable.$converteractors.toSql(actors.value),
      );
    }
    if (genres.present) {
      map['genres'] = Variable<String>(
        $MovieTableTable.$convertergenres.toSql(genres.value),
      );
    }
    if (extract.present) {
      map['extract'] = Variable<String>(extract.value);
    }
    if (thumbnail.present) {
      map['thumbnail'] = Variable<String>(thumbnail.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovieLocalCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('year: $year, ')
          ..write('actors: $actors, ')
          ..write('genres: $genres, ')
          ..write('extract: $extract, ')
          ..write('thumbnail: $thumbnail, ')
          ..write('rating: $rating')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MovieTableTable movieTable = $MovieTableTable(this);
  late final MovieDaoImpl movieDaoImpl = MovieDaoImpl(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [movieTable];
}

typedef $$MovieTableTableCreateCompanionBuilder =
    MovieLocalCompanion Function({
      Value<int> id,
      required String title,
      required int year,
      required List<String> actors,
      required List<String> genres,
      required String extract,
      required String thumbnail,
      required double rating,
    });
typedef $$MovieTableTableUpdateCompanionBuilder =
    MovieLocalCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<int> year,
      Value<List<String>> actors,
      Value<List<String>> genres,
      Value<String> extract,
      Value<String> thumbnail,
      Value<double> rating,
    });

class $$MovieTableTableFilterComposer
    extends Composer<_$AppDatabase, $MovieTableTable> {
  $$MovieTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get actors => $composableBuilder(
    column: $table.actors,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get genres => $composableBuilder(
    column: $table.genres,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get extract => $composableBuilder(
    column: $table.extract,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnail => $composableBuilder(
    column: $table.thumbnail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MovieTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MovieTableTable> {
  $$MovieTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actors => $composableBuilder(
    column: $table.actors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genres => $composableBuilder(
    column: $table.genres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extract => $composableBuilder(
    column: $table.extract,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnail => $composableBuilder(
    column: $table.thumbnail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MovieTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovieTableTable> {
  $$MovieTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get actors =>
      $composableBuilder(column: $table.actors, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get genres =>
      $composableBuilder(column: $table.genres, builder: (column) => column);

  GeneratedColumn<String> get extract =>
      $composableBuilder(column: $table.extract, builder: (column) => column);

  GeneratedColumn<String> get thumbnail =>
      $composableBuilder(column: $table.thumbnail, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);
}

class $$MovieTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MovieTableTable,
          MovieLocal,
          $$MovieTableTableFilterComposer,
          $$MovieTableTableOrderingComposer,
          $$MovieTableTableAnnotationComposer,
          $$MovieTableTableCreateCompanionBuilder,
          $$MovieTableTableUpdateCompanionBuilder,
          (
            MovieLocal,
            BaseReferences<_$AppDatabase, $MovieTableTable, MovieLocal>,
          ),
          MovieLocal,
          PrefetchHooks Function()
        > {
  $$MovieTableTableTableManager(_$AppDatabase db, $MovieTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovieTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovieTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovieTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<List<String>> actors = const Value.absent(),
                Value<List<String>> genres = const Value.absent(),
                Value<String> extract = const Value.absent(),
                Value<String> thumbnail = const Value.absent(),
                Value<double> rating = const Value.absent(),
              }) => MovieLocalCompanion(
                id: id,
                title: title,
                year: year,
                actors: actors,
                genres: genres,
                extract: extract,
                thumbnail: thumbnail,
                rating: rating,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required int year,
                required List<String> actors,
                required List<String> genres,
                required String extract,
                required String thumbnail,
                required double rating,
              }) => MovieLocalCompanion.insert(
                id: id,
                title: title,
                year: year,
                actors: actors,
                genres: genres,
                extract: extract,
                thumbnail: thumbnail,
                rating: rating,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MovieTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MovieTableTable,
      MovieLocal,
      $$MovieTableTableFilterComposer,
      $$MovieTableTableOrderingComposer,
      $$MovieTableTableAnnotationComposer,
      $$MovieTableTableCreateCompanionBuilder,
      $$MovieTableTableUpdateCompanionBuilder,
      (MovieLocal, BaseReferences<_$AppDatabase, $MovieTableTable, MovieLocal>),
      MovieLocal,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MovieTableTableTableManager get movieTable =>
      $$MovieTableTableTableManager(_db, _db.movieTable);
}
