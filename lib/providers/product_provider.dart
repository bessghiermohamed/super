import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../models/product.dart';
import '../models/category.dart';
import '../services/mock_data_service.dart';

/// مزود المنتجات - Product Provider
/// يدير حالة المنتجات والتصنيفات وعمليات البحث
class ProductProvider extends ChangeNotifier {
  final StorageService _storageService;

  ProductProvider({required StorageService storageService})
      : _storageService = storageService {
    _loadInitialData();
  }

  // === الحالة ===
  List<Product> _products = [];
  List<Category> _categories = [];
  List<Product> _filteredProducts = [];
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  String _selectedCategory = 'الكل';
  String _searchQuery = '';
  bool _isInitialized = false;

  // === Getters ===
  List<Product> get products => _products;
  List<Category> get categories => _categories;
  List<Product> get filteredProducts => _filteredProducts;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isInitialized => _isInitialized;

  /// تحميل البيانات الأولية بشكل غير متزامن
  void _loadInitialData() {
    _isLoading = true;
    _hasError = false;
    _isInitialized = false;
    notifyListeners();

    // استخدام Future.microtask لضمان تحديث الواجهة
    Future.microtask(() {
      try {
        _products = MockDataService.getProducts();
        _categories = MockDataService.getCategories();
        _filteredProducts = List.from(_products);
        _isLoading = false;
        _isInitialized = true;
        debugPrint('✅ ProductProvider: تم تحميل ${_products.length} منتج و ${_categories.length} تصنيف');
        notifyListeners();
      } catch (e) {
        _isLoading = false;
        _hasError = true;
        _isInitialized = true;
        _errorMessage = e.toString();
        debugPrint('❌ ProductProvider: خطأ في تحميل البيانات: $e');
        notifyListeners();
      }
    });
  }

  /// إعادة تحميل البيانات
  void refresh() {
    _loadInitialData();
  }

  /// تصفية المنتجات حسب التصنيف
  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
  }

  /// البحث عن المنتجات
  void searchProducts(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  /// تطبيق جميع التصفيات
  void _applyFilters() {
    _filteredProducts = _products.where((product) {
      // تصفية حسب التصنيف
      final matchesCategory = _selectedCategory == 'الكل' ||
          product.category == _selectedCategory;

      // تصفية حسب البحث
      final matchesSearch = _searchQuery.isEmpty ||
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.description.toLowerCase().contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();

    notifyListeners();
  }

  /// الحصول على منتج بواسطة المعرف
  Product? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  /// الحصول على منتجات تصنيف معين
  List<Product> getProductsByCategory(String category) {
    return _products.where((product) => product.category == category).toList();
  }

  /// إضافة منتج جديد (للإدارة)
  void addProduct(Product product) {
    _products.add(product);
    _applyFilters(); // notifyListeners مضمّنة داخل _applyFilters
  }

  /// تحديث منتج (للإدارة)
  void updateProduct(Product updatedProduct) {
    final index = _products.indexWhere((p) => p.id == updatedProduct.id);
    if (index != -1) {
      _products[index] = updatedProduct;
      _applyFilters(); // notifyListeners مضمّنة داخل _applyFilters
    }
  }

  /// حذف منتج (للإدارة)
  void deleteProduct(String productId) {
    _products.removeWhere((p) => p.id == productId);
    _applyFilters(); // notifyListeners مضمّنة داخل _applyFilters
  }

  /// إعادة تصفية البحث
  void clearSearch() {
    _searchQuery = '';
    _applyFilters();
  }

  /// إعادة تصفية التصنيف
  void clearCategoryFilter() {
    _selectedCategory = 'الكل';
    _applyFilters();
  }
}
