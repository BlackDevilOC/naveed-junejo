class AppConstants {
  static const String appName = 'Fabric Bazaar';
  static const String appTagline = 'Premium Fabrics, Delivered';
  static const String currency = 'Rs. ';

  // Placeholder image URLs (picsum for reliable static images)
  static const String fabricBase = 'https://picsum.photos/seed/';

  static List<Map<String, dynamic>> banners = [
    {
      'title': 'Summer Collection 2025',
      'subtitle': 'Up to 40% off on Lawn & Chiffon',
      'gradient': [0xFF6C3483, 0xFFE91E8C],
      'tag': 'SALE',
    },
    {
      'title': 'Premium Silk Range',
      'subtitle': 'Luxury fabrics at your doorstep',
      'gradient': [0xFF1A237E, 0xFF7B1FA2],
      'tag': 'NEW',
    },
    {
      'title': 'Winter Arrivals',
      'subtitle': 'Warm woolen & flannel fabrics',
      'gradient': [0xFF004D40, 0xFF00796B],
      'tag': 'HOT',
    },
    {
      'title': 'Designer Edition',
      'subtitle': 'Exclusive hand-crafted designs',
      'gradient': [0xFFBF360C, 0xFFE91E8C],
      'tag': 'EXCLUSIVE',
    },
  ];

  static List<Map<String, dynamic>> categories = [
    {'name': 'Lawn', 'icon': '🌿', 'color': 0xFF4CAF50, 'count': 142},
    {'name': 'Cotton', 'icon': '☁️', 'color': 0xFF2196F3, 'count': 98},
    {'name': 'Silk', 'icon': '✨', 'color': 0xFF9C27B0, 'count': 67},
    {'name': 'Chiffon', 'icon': '🎀', 'color': 0xFFE91E63, 'count': 54},
    {'name': 'Linen', 'icon': '🍂', 'color': 0xFF795548, 'count': 43},
    {'name': 'Winter', 'icon': '❄️', 'color': 0xFF03A9F4, 'count': 89},
    {'name': 'Designer', 'icon': '👑', 'color': 0xFFFF9800, 'count': 31},
    {'name': 'Khaddar', 'icon': '🧵', 'color': 0xFF607D8B, 'count': 75},
  ];

  static List<String> languages = ['English', 'اردو', 'سنڌي', 'عربي'];
}
