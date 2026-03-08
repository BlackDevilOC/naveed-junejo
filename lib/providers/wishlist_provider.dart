import 'package:flutter/foundation.dart';
import '../models/fabric_model.dart';

class WishlistProvider extends ChangeNotifier {
  final Set<String> _wishlistIds = {};

  Set<String> get wishlistIds => Set.unmodifiable(_wishlistIds);

  bool isWishlisted(String fabricId) => _wishlistIds.contains(fabricId);

  void toggle(String fabricId) {
    if (_wishlistIds.contains(fabricId)) {
      _wishlistIds.remove(fabricId);
    } else {
      _wishlistIds.add(fabricId);
    }
    notifyListeners();
  }

  List<Fabric> getWishlistedFabrics(List<Fabric> allFabrics) {
    return allFabrics.where((f) => _wishlistIds.contains(f.id)).toList();
  }
}
