import 'dart:convert';

import 'package:drift/drift.dart';

part '_actors_converter.dart';

part '_genres_converter.dart';

abstract class StringToListConverter extends TypeConverter<List<String>, String> {
  const StringToListConverter();

  @override
  List<String> fromSql(String fromDb) => (jsonDecode(fromDb) as List).map((e) => e.toString()).toList();

  @override
  String toSql(List<String> value) => jsonEncode(value);
}