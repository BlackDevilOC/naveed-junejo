import 'dart:ui';

class FabricColor {
  final String name;
  final Color color;
  final bool inStock;

  const FabricColor({
    required this.name,
    required this.color,
    this.inStock = true,
  });
}

class Fabric {
  final String id;
  final String name;
  final String category;
  final double pricePerMeter;
  final String description;
  final List<String> imageUrls;
  final List<FabricColor> colors;
  final double rating;
  final int reviewCount;
  final int stockMeters;
  final bool isNew;
  final bool isOnSale;
  final double? originalPrice;
  final bool isFeatured;
  final String material;
  final String origin;

  const Fabric({
    required this.id,
    required this.name,
    required this.category,
    required this.pricePerMeter,
    required this.description,
    required this.imageUrls,
    required this.colors,
    this.rating = 4.5,
    this.reviewCount = 0,
    this.stockMeters = 100,
    this.isNew = false,
    this.isOnSale = false,
    this.originalPrice,
    this.isFeatured = false,
    this.material = '',
    this.origin = 'Pakistan',
  });
}

class CartItem {
  final Fabric fabric;
  final FabricColor selectedColor;
  int meters;

  CartItem({
    required this.fabric,
    required this.selectedColor,
    this.meters = 1,
  });

  double get totalPrice => fabric.pricePerMeter * meters;
}

class Order {
  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final String status;
  final DateTime date;
  final String address;
  final String paymentMethod;

  const Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.date,
    required this.address,
    required this.paymentMethod,
  });
}
