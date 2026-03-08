import 'package:flutter/foundation.dart';
import '../models/fabric_model.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [
    Order(
      id: 'ORD-2025-001',
      items: [],
      totalAmount: 4250,
      status: 'Delivered',
      date: DateTime.now().subtract(const Duration(days: 15)),
      address: '123 Model Town, Lahore',
      paymentMethod: 'Cash on Delivery',
    ),
    Order(
      id: 'ORD-2025-002',
      items: [],
      totalAmount: 7600,
      status: 'Shipped',
      date: DateTime.now().subtract(const Duration(days: 3)),
      address: '45 Gulshan-e-Iqbal, Karachi',
      paymentMethod: 'Online Payment',
    ),
    Order(
      id: 'ORD-2025-003',
      items: [],
      totalAmount: 2100,
      status: 'Confirmed',
      date: DateTime.now().subtract(const Duration(days: 1)),
      address: '78 F-7, Islamabad',
      paymentMethod: 'Cash on Delivery',
    ),
  ];

  List<Order> get orders => List.unmodifiable(_orders);

  void placeOrder({
    required List<CartItem> items,
    required double totalAmount,
    required String address,
    required String paymentMethod,
  }) {
    final order = Order(
      id: 'ORD-2025-${(_orders.length + 1).toString().padLeft(3, '0')}',
      items: items,
      totalAmount: totalAmount,
      status: 'Pending',
      date: DateTime.now(),
      address: address,
      paymentMethod: paymentMethod,
    );
    _orders.insert(0, order);
    notifyListeners();
  }
}
