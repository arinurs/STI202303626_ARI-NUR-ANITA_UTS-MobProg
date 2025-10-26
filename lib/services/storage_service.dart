import 'dart:io';
import 'dart:convert';
import 'package:path_provider/path_provider.dart';
import '../models/event.dart';

class StorageService {
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/events.json');
  }

  Future<List<Event>> loadEvents() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        final contents = await file.readAsString();
        final List<dynamic> jsonData = json.decode(contents);
        return jsonData.map((e) => Event.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error loading events: $e');
      return [];
    }
  }

  Future<void> saveEvents(List<Event> events) async {
    try {
      final file = await _localFile;
      final jsonData = events.map((e) => e.toJson()).toList();
      await file.writeAsString(json.encode(jsonData));
    } catch (e) {
      print('Error saving events: $e');
    }
  }
}