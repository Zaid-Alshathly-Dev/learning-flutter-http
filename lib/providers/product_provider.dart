import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../services/cache_service.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<int> _favoriteIds = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isOfflineMode = false;

  List<Product> get products => _products;
  List<Product> get favorites => _products.where((p) => _favoriteIds.contains(p.id)).toList();
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isOfflineMode => _isOfflineMode;

  ProductProvider() {
    loadFavorites();
    fetchProducts();
  }

  // تمرين 1 + 3: جلب المنتجات مع Offline Support
  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = null;
    _isOfflineMode = false;
    notifyListeners();

    try {
      // محاولة جلب من API (تمرين 1)
      final products = await ApiService.getProducts();
      _products = products;
      
      // تمرين 3: حفظ في cache
      await CacheService.saveProducts(products);
      
      _isOfflineMode = false;
    } catch (e) {
      // تمرين 3: فشل → تحميل من cache
      final cached = await CacheService.loadProducts();
      if (cached != null && cached.isNotEmpty) {
        _products = cached;
        _isOfflineMode = true;
        _errorMessage = 'وضع عدم الاتصال - عرض آخر منتجات محفوظة';
      } else {
        _errorMessage = 'لا يوجد إنترنت ولا بيانات مخزنة';
        _products = [];
      }
    }

    _syncFavoritesStatus();
    _isLoading = false;
    notifyListeners();
  }

  // تمرين 2: إضافة/إزالة مفضلة
  Future<void> toggleFavorite(int productId) async {
    if (_favoriteIds.contains(productId)) {
      _favoriteIds.remove(productId);
    } else {
      _favoriteIds.add(productId);
    }

    await FavoritesService.saveFavorites(_favoriteIds);
    _syncFavoritesStatus();
    notifyListeners();
  }

  // تمرين 2: تحميل المفضلات عند بدء التشغيل
  Future<void> loadFavorites() async {
    _favoriteIds = await FavoritesService.loadFavorites();
    _syncFavoritesStatus();
    notifyListeners();
  }

  void _syncFavoritesStatus() {
    for (int i = 0; i < _products.length; i++) {
      _products[i].isFavorite = _favoriteIds.contains(_products[i].id);
    }
  }

  // تحديث يدوي (سحب للأسفل)
  Future<void> refresh() async {
    await fetchProducts();
  }
}