import 'package:flutter_test/flutter_test.dart';

import 'package:mobile_widgets_app/utils/app_state.dart';
import 'package:mobile_widgets_app/utils/constants.dart';

void main() {
  group('AppState Tests', () {
    test('toggleFavorite adds and removes product', () {
      final state = AppState(user: defaultUser);
      final p = products.first;

      state.toggleFavorite(p);
      expect(state.isFavorite(p), isTrue);
      expect(state.favoriteProducts.length, 1);

      state.toggleFavorite(p);
      expect(state.isFavorite(p), isFalse);
      expect(state.favoriteProducts, isEmpty);
    });

    test('addToCart counts items and total', () {
      final state = AppState();
      state.addToCart(products[0]);
      state.addToCart(products[1]);

      expect(state.cartItemsCount, 2);
      expect(state.cartTotal, products[0].price + products[1].price);

      state.clearCart();
      expect(state.cartItemsCount, 0);
      expect(state.cartTotal, 0);
    });

    test('notifies listeners', () {
      final state = AppState();
      var calls = 0;
      state.addListener(() => calls++);

      state.addToCart(products.first);
      state.toggleFavorite(products.first);
      expect(calls, 2);
    });

    test('updateUser changes name and email', () {
      final state = AppState(user: defaultUser);
      state.updateUser(name: ' Іван ', email: 'ivan@example.com');

      expect(state.currentUser!.name, 'Іван');
      expect(state.currentUser!.email, 'ivan@example.com');
      expect(state.currentUser!.bio, defaultUser.bio);
    });

    test('updateUser validates data', () {
      final state = AppState(user: defaultUser);

      expect(
        () => state.updateUser(name: '', email: 'a@b.com'),
        throwsArgumentError,
      );
      expect(
        () => state.updateUser(name: 'Іван', email: 'ivan'),
        throwsArgumentError,
      );
      expect(state.currentUser!.name, defaultUser.name);
    });

    test('favoriteProducts cannot be changed from outside', () {
      final state = AppState();
      expect(
        () => state.favoriteProducts.add(products.first),
        throwsUnsupportedError,
      );
    });
  });
}
