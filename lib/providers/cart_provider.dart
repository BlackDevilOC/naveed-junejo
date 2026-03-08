import 'package:flutter/foundation.dart';
import '../models/fabric_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  String _promoCode = '';
  double _discount = 0;

  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.length;
  String get promoCode => _promoCode;
  double get discount => _discount;

  double get subtotal =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);

  double get total => subtotal - _discount;

  bool isInCart(String fabricId) =>
      _items.any((item) => item.fabric.id == fabricId);

  void addItem(Fabric fabric, FabricColor color, int meters) {
    final existingIndex = _items.indexWhere(
      (item) => item.fabric.id == fabric.id && item.selectedColor.name == color.name,
    );
    if (existingIndex >= 0) {
      _items[existingIndex].meters += meters;
    } else {
      _items.add(CartItem(fabric: fabric, selectedColor: color, meters: meters));
    }
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void updateMeters(int index, int meters) {
    if (meters <= 0) {
      removeItem(index);
    } else {
      _items[index].meters = meters;
      notifyListeners();
    }
  }

  void applyPromoCode(String code) {
    _promoCode = code;
    if (code.toUpperCase() == 'FABRIC20') {
      _discount = subtotal * 0.20;
    } else if (code.toUpperCase() == 'WELCOME10') {
      _discount = subtotal * 0.10;
    } else if (code.toUpperCase() == 'SAVE50') {
      _discount = 50;
    } else {
      _discount = 0;
      _promoCode = '';
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _promoCode = '';
    _discount = 0;
    notifyListeners();
  }
}
