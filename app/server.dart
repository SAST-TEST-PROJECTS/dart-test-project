import 'dart:convert';
import 'dart:io';

import 'file_service.dart';
import 'user_repository.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';
import 'package:sqlite3/sqlite3.dart';

final fileService = FileService('./documents');
final userRepository = UserRepository(sqlite3.open('app.db'));

Response getDocument(Request request) {
  final name = request.url.queryParameters['name'] ?? '';
  return Response.ok(fileService.readDocument(name));
}

Response searchUsers(Request request) {
  final name = request.url.queryParameters['name'] ?? '';
  return Response.ok(jsonEncode(userRepository.findByName(name)));
}

Future<void> main() async {
  final router = Router()
    ..get('/documents', getDocument)
    ..get('/users', searchUsers);
  await shelf_io.serve(router.call, InternetAddress.anyIPv4, 8080);
}
