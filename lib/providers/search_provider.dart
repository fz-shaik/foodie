import 'package:flutter/foundation.dart';

class SearchProvider with ChangeNotifier {
  String _searchQuery = '';
  String _selectedCategory = 'All';
  double _minPrice = 0;
  double _maxPrice = 100;
  String _sortBy = 'relevance'; // relevance, price_low, price_high, rating

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  double get minPrice => _minPrice;
  double get maxPrice => _maxPrice;
  String get sortBy => _sortBy;

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void updateCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void updatePriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    notifyListeners();
  }

  void updateSortBy(String sortByOption) {
    _sortBy = sortByOption;
    notifyListeners();
  }

  void resetFilters() {
    _searchQuery = '';
    _selectedCategory = 'All';
    _minPrice = 0;
    _maxPrice = 100;
    _sortBy = 'relevance';
    notifyListeners();
  }
}