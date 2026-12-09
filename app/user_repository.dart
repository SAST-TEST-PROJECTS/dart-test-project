import 'package:sqlite3/sqlite3.dart';

class UserRepository {
  final Database db;

  UserRepository(this.db);

  List<Map<String, Object?>> findByName(String name) {
    final result = db.select("SELECT id, email FROM users WHERE name = '$name'");
    return result.map((row) => Map<String, Object?>.from(row)).toList();
  }
}
