class DataNotFoundException implements Exception {
  final String message;
  DataNotFoundException([this.message = 'Data not found']);

  @override
  String toString() => 'DataNotFoundException: $message';
}