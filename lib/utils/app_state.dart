import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../models/user.dart';

class AppState extends ChangeNotifier {
  AppState({User? user}) : _currentUser = user;

  List<Product> _favoriteProducts = [];
  User? _currentUser;
  int _cartItemsCount = 0;
  int _cartTotal = 0;

  List<Product> get favoriteProducts => List.unmodifiable(_favoriteProducts);
  User? get currentUser => _currentUser;
  int get cartItemsCount => _cartItemsCount;
  int get cartTotal => _cartTotal;

  bool isFavorite(Product product) {
    return _favoriteProducts.any((p) => p.id == product.id);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      _favoriteProducts =
          _favoriteProducts.where((p) => p.id != product.id).toList();
    } else {
      _favoriteProducts = [..._favoriteProducts, product];
    }
    notifyListeners();
  }

  void addToCart(Product product) {
    _cartItemsCount++;
    _cartTotal += product.price;
    notifyListeners();
  }

  void clearCart() {
    _cartItemsCount = 0;
    _cartTotal = 0;
    notifyListeners();
  }

  void updateUser({required String name, required String email}) {
    final newName = name.trim();
    final newEmail = email.trim();
    if (newName.isEmpty) {
      throw ArgumentError("Ім'я не може бути порожнім");
    }
    if (!newEmail.contains('@') || !newEmail.contains('.')) {
      throw ArgumentError('Невірний email');
    }
    final user = _currentUser ?? User(name: newName, email: newEmail);
    _currentUser = user.copyWith(name: newName, email: newEmail);
    notifyListeners();
  }
}
