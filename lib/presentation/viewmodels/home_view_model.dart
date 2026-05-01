import 'package:app_descuento_virtual/data/models/discount.dart';
import 'package:app_descuento_virtual/domain/use_cases/delete_discount_use_case.dart';
import 'package:app_descuento_virtual/domain/use_cases/get_discount_use_case.dart';
import 'package:app_descuento_virtual/domain/use_cases/toggle_favorite_use_case.dart';
import 'package:app_descuento_virtual/presentation/viewmodels/view_state.dart';
import 'package:flutter/foundation.dart';

class HomeViewModel extends ChangeNotifier {
  final GetDiscountUseCase _getDiscountUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;
  final DeleteDiscountUseCase _deleteDiscountUseCase;

  HomeViewModel({
    required GetDiscountUseCase getDiscountUseCase,
    required ToggleFavoriteUseCase toggleFavoriteUseCase,
    required DeleteDiscountUseCase deleteDiscountUseCase,
  })  : _getDiscountUseCase = getDiscountUseCase,
        _toggleFavoriteUseCase = toggleFavoriteUseCase,
        _deleteDiscountUseCase = deleteDiscountUseCase;

  ViewState _state = ViewState.idle;
  List<Discount> _discounts = [];
  String _selectedCategoryId = 'all';
  String _searchQuery = '';
  String? _errorMessage;

  ViewState get state => _state;
  List<Discount> get discounts => _discounts;
  String get selectedCategoryId => _selectedCategoryId;
  String get searchQuery => _searchQuery;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == ViewState.loading;

  Future<void> loadDiscounts() async {
    _setState(ViewState.loading);

    try {
      _discounts = await _getDiscountUseCase(
        categoryId: _selectedCategoryId,
        query: _searchQuery.isNotEmpty ? _searchQuery : null,
      );

      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = 'Error al cargar descuentos: $e';
      _setState(ViewState.error);
    }
  }

  void _setState(ViewState state) {
    _state = state;
    notifyListeners();
  }

  void selectCategory(String categoryId) {
    if (_selectedCategoryId == categoryId) {
      return;
    }

    _selectedCategoryId = categoryId;
    _searchQuery = '';
    loadDiscounts();
  }

  void search(String query) {
    _searchQuery = query;
    _selectedCategoryId = 'all';
    loadDiscounts();
  }

  void clearSearch() {
    _searchQuery = '';
    loadDiscounts();
  }

  Future<void> toggleFavorite(int id, bool currentValue) async {
    try {
      await _toggleFavoriteUseCase(id, currentValue);

      final index = _discounts.indexWhere((discount) => discount.id == id);

      if (index != -1) {
        _discounts[index] = _discounts[index].copyWith(
          isFavorite: !currentValue,
        );
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Error al actualizar favorito';
      notifyListeners();
    }
  }

  Future<void> deleteDiscount(int id) async {
    try {
      await _deleteDiscountUseCase(id);
      _discounts.removeWhere((discount) => discount.id == id);
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al eliminar descuento';
      notifyListeners();
    }
  }
}