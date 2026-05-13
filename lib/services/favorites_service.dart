import 'dart:io';
import 'dart:convert';
import 'package:path_provider/path_provider.dart';

class FavoritesService {
  static Future<File> _getFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/favorites.json');
  }

  static Future<void> saveFavorites(List<int> favoriteIds) async {
    try {
      final file = await _getFile();
      await file.writeAsString(jsonEncode(favoriteIds));
    } catch (e) {
      throw Exception('فشل في حفظ المفضلات: $e');
    }
  }

  static Future<List<int>> loadFavorites() async {
    try {
      final file = await _getFile();
      if (!await file.exists()) return [];
      final contents = await file.readAsString();
      return List<int>.from(jsonDecode(contents));
    } catch (e) {
      return [];
    }
  }
}