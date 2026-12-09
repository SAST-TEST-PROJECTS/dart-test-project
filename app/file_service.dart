import 'dart:io';

class FileService {
  final String baseDir;

  FileService(this.baseDir);

  String readDocument(String name) {
    final file = File('$baseDir/$name');
    return file.readAsStringSync();
  }
}
