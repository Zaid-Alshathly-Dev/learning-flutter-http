import 'dart:io';
import 'dart:convert';
import 'package:path_provider/path_provider.dart';
import '../models/product.dart';

class CacheService {
  static Future<File> _getCacheFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/products_cache.json');
  }

  static Future<void> saveProducts(List<Product> products) async {
    try {
      final file = await _getCacheFile();
      final jsonList = products.map((p) => p.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      print('خطأ في حفظ cache: $e');
    }
  }

  static Future<List<Product>?> loadProducts() async {
    try {
      final file = await _getCacheFile();
      if (!await file.exists()) return null;
      final contents = await file.readAsString();
      List<dynamic> jsonList = jsonDecode(contents);
      return jsonList.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      return null;
    }
  }

  static Future<void> clearCache() async {
    try {
      final file = await _getCacheFile();
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      print('خطأ في مسح cache: $e');
    }
  }
}