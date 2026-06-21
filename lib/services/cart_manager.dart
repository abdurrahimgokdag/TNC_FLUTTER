import 'package:flutter/foundation.dart';
import 'package:gokray_b2b/models/product_model.dart';

/// Sepet verisini uygulama genelinde yöneten Singleton sınıf.
class CartManager {
  CartManager._();

  static final CartManager instance = CartManager._();

  final ValueNotifier<List<Product>> items = ValueNotifier<List<Product>>([]);

  int get itemCount => items.value.length;

  double get totalPrice =>
      items.value.fold(0, (sum, product) => sum + product.price);

  void addProduct(Product product) {
    items.value = [...items.value, product];
  }

  void removeAt(int index) {
    final updated = List<Product>.from(items.value)..removeAt(index);
    items.value = updated;
  }

  void clear() {
    items.value = [];
  }
}
