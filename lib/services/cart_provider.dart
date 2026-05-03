import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/producto.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void agregar(Producto producto) {
    int index = _items.indexWhere((item) => item.producto.id == producto.id);
    if (index >= 0) {
      _items[index].cantidad++;
    } else {
      _items.add(CartItem(producto: producto));
    }
    notifyListeners();
  }

  void quitar(String id) {
    _items.removeWhere((item) => item.producto.id == id);
    notifyListeners();
  }

  void limpiar() {
    _items.clear();
    notifyListeners();
  }

  double get total {
    return _items.fold(0, (sum, item) => sum + (item.producto.precio * item.cantidad));
  }
}