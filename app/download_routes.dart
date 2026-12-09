import 'dart:io';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

Response downloadReport(Request request) {
  final report = request.url.queryParameters['report'] ?? '';
  final bytes = File('./reports/$report').readAsBytesSync();
  return Response.ok(bytes);
}

Router buildDownloadRouter() {
  return Router()..get('/reports', downloadReport);
}
