import 'package:flutter/foundation.dart';

class CoffeeDetailProvider extends ChangeNotifier {
  int _selectedSizeIndex = 1;
  int _quantity = 1;
  bool _isFavorite = false;

  int get selectedSizeIndex => _selectedSizeIndex;
  int get quantity => _quantity;
  bool get isFavorite => _isFavorite;

  void selectSize(int index) {
    if (_selectedSizeIndex == index) return;
    _selectedSizeIndex = index;
    notifyListeners();
  }

  void incrementQuantity() {
    _quantity++;
    notifyListeners();
  }

  void decrementQuantity() {
    if (_quantity <= 1) return;
    _quantity--;
    notifyListeners();
  }

  void toggleFavorite() {
    _isFavorite = !_isFavorite;
    notifyListeners();
  }
}
