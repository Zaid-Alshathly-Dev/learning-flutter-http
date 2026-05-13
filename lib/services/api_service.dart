import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../utils/constants.dart';

class ApiService {
  static Future<List<Product>> getProducts() async {
    final response = await http.get(
          Uri.parse(AppConstants.apiUrl))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('فشل في تحميل المنتجات: ${response.statusCode}');
    }
  }
}