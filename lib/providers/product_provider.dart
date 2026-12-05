import 'package:flutter/foundation.dart';
import '../data/products_data.dart';
import '../models/product.dart';

/// Bonus: manages search text and selected category filter via Provider.
class ProductProvider extends ChangeNotifier {
  static const String allCategory = 'All';

  final List<Product> _products = productsData;
  String _searchQuery = '';
  String _selectedCategory = allCategory;

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  List<String> get categories => [
        allCategory,
        ..._products.map((p) => p.category).toSet(),
      ];

  List<Product> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    return _products.where((p) {
      final matchesCategory =
          _selectedCategory == allCategory || p.category == _selectedCategory;
      final matchesSearch = query.isEmpty || p.name.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}
