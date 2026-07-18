import 'package:flutter/material.dart';
import '../../../core/models/property_model.dart';
import '../domain/property_repository.dart';

enum PropertyViewMode { grid, list }

/// Property state provider
class PropertyProvider extends ChangeNotifier {
  final PropertyRepository _repository;

  PropertyProvider(this._repository);

  // ─── State ─────────────────────────────────────────────────────────────────
  List<PropertyModel> _featuredProperties = [];
  List<PropertyModel> _allProperties = [];
  List<PropertyModel> _myProperties = [];
  List<String> _favorites = [];
  PropertyModel? _selectedProperty;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedType = 'All';
  String _selectedCity = '';
  double _minPrice = 0;
  double _maxPrice = 50000;
  PropertyViewMode _viewMode = PropertyViewMode.list;
  bool _hasMore = true;
  int _currentPage = 0;

  // ─── Getters ───────────────────────────────────────────────────────────────
  List<PropertyModel> get featuredProperties => _featuredProperties;
  List<PropertyModel> get allProperties => _allProperties;
  List<PropertyModel> get myProperties => _myProperties;
  List<String> get favorites => _favorites;
  PropertyModel? get selectedProperty => _selectedProperty;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get selectedType => _selectedType;
  String get selectedCity => _selectedCity;
  double get minPrice => _minPrice;
  double get maxPrice => _maxPrice;
  PropertyViewMode get viewMode => _viewMode;
  bool get hasMore => _hasMore;

  bool isFavorite(String id) => _favorites.contains(id);

  // ─── Load Featured ─────────────────────────────────────────────────────────
  Future<void> loadFeaturedProperties() async {
    _setLoading(true);
    try {
      _featuredProperties = await _repository.getFeaturedProperties();
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  // ─── Load All ──────────────────────────────────────────────────────────────
  Future<void> loadProperties({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 0;
      _hasMore = true;
      _allProperties = [];
    }
    if (!_hasMore) return;

    if (_currentPage == 0) {
      _setLoading(true);
    } else {
      _isLoadingMore = true;
      notifyListeners();
    }

    try {
      final result = await _repository.getProperties(
        page: _currentPage,
        type: _selectedType == 'All' ? null : _selectedType,
        city: _selectedCity.isEmpty ? null : _selectedCity,
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        search: _searchQuery.isEmpty ? null : _searchQuery,
      );

      if (refresh) {
        _allProperties = result;
      } else {
        _allProperties.addAll(result);
      }

      _hasMore = result.length >= 10;
      _currentPage++;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  // ─── Load My Properties ────────────────────────────────────────────────────
  Future<void> loadMyProperties(String ownerId) async {
    _setLoading(true);
    try {
      _myProperties = await _repository.getMyProperties(ownerId);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  // ─── Add Property ──────────────────────────────────────────────────────────
  Future<bool> addProperty(PropertyModel property) async {
    _setLoading(true);
    try {
      final added = await _repository.addProperty(property);
      _myProperties.insert(0, added);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ─── Update Property ───────────────────────────────────────────────────────
  Future<bool> updateProperty(PropertyModel property) async {
    _setLoading(true);
    try {
      await _repository.updateProperty(property);
      final idx = _myProperties.indexWhere((p) => p.id == property.id);
      if (idx != -1) _myProperties[idx] = property;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ─── Delete Property ───────────────────────────────────────────────────────
  Future<bool> deleteProperty(String id) async {
    _setLoading(true);
    try {
      await _repository.deleteProperty(id);
      _myProperties.removeWhere((p) => p.id == id);
      _allProperties.removeWhere((p) => p.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // ─── Toggle Favorite ───────────────────────────────────────────────────────
  void toggleFavorite(String propertyId) {
    if (_favorites.contains(propertyId)) {
      _favorites.remove(propertyId);
    } else {
      _favorites.add(propertyId);
    }
    notifyListeners();
  }

  // ─── Filters ───────────────────────────────────────────────────────────────
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
    loadProperties(refresh: true);
  }

  void setTypeFilter(String type) {
    _selectedType = type;
    notifyListeners();
    loadProperties(refresh: true);
  }

  void setCityFilter(String city) {
    _selectedCity = city;
    notifyListeners();
    loadProperties(refresh: true);
  }

  void setPriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    notifyListeners();
    loadProperties(refresh: true);
  }

  void toggleViewMode() {
    _viewMode = _viewMode == PropertyViewMode.grid
        ? PropertyViewMode.list
        : PropertyViewMode.grid;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedType = 'All';
    _selectedCity = '';
    _minPrice = 0;
    _maxPrice = 50000;
    notifyListeners();
    loadProperties(refresh: true);
  }

  void selectProperty(PropertyModel property) {
    _selectedProperty = property;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
