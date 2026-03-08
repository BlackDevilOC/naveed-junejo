import 'package:flutter/material.dart';
import '../models/fabric_model.dart';

class FabricData {
  static const List<FabricColor> lawnColors = [
    FabricColor(name: 'White', color: Color(0xFFF5F5F5)),
    FabricColor(name: 'Blush Pink', color: Color(0xFFFFC0CB)),
    FabricColor(name: 'Sky Blue', color: Color(0xFF87CEEB)),
    FabricColor(name: 'Mint Green', color: Color(0xFF98FB98)),
    FabricColor(name: 'Lavender', color: Color(0xFFE6E6FA)),
    FabricColor(name: 'Coral', color: Color(0xFFFF7F7F), inStock: false),
  ];

  static const List<FabricColor> silkColors = [
    FabricColor(name: 'Ivory', color: Color(0xFFFFFFF0)),
    FabricColor(name: 'Royal Blue', color: Color(0xFF4169E1)),
    FabricColor(name: 'Emerald', color: Color(0xFF50C878)),
    FabricColor(name: 'Burgundy', color: Color(0xFF800020)),
    FabricColor(name: 'Gold', color: Color(0xFFFFD700), inStock: false),
  ];

  static const List<FabricColor> cottonColors = [
    FabricColor(name: 'White', color: Color(0xFFFFFFFF)),
    FabricColor(name: 'Black', color: Color(0xFF212121)),
    FabricColor(name: 'Navy', color: Color(0xFF001F5B)),
    FabricColor(name: 'Red', color: Color(0xFFD32F2F)),
    FabricColor(name: 'Olive', color: Color(0xFF808000)),
    FabricColor(name: 'Maroon', color: Color(0xFF800000)),
  ];

  static const List<FabricColor> chiffonColors = [
    FabricColor(name: 'Peach', color: Color(0xFFFFDAB9)),
    FabricColor(name: 'Mint', color: Color(0xFF98FF98)),
    FabricColor(name: 'Lilac', color: Color(0xFFC8A2C8)),
    FabricColor(name: 'Beige', color: Color(0xFFF5F5DC)),
    FabricColor(name: 'Rose Gold', color: Color(0xFFB76E79), inStock: false),
  ];

  static const List<FabricColor> winterColors = [
    FabricColor(name: 'Charcoal', color: Color(0xFF36454F)),
    FabricColor(name: 'Camel', color: Color(0xFFC19A6B)),
    FabricColor(name: 'Forest Green', color: Color(0xFF228B22)),
    FabricColor(name: 'Burgundy', color: Color(0xFF800020)),
    FabricColor(name: 'Grey', color: Color(0xFF9E9E9E)),
  ];

  static final List<Fabric> allFabrics = [
    Fabric(
      id: 'f001',
      name: 'Premium Lawn Embroidered',
      category: 'Lawn',
      pricePerMeter: 850,
      description:
          'Exquisite embroidered lawn fabric with intricate floral patterns. Perfect for summer suits and kurtas. Made from 100% fine lawn cotton.',
      imageUrls: [
        'https://picsum.photos/seed/lawn1/400/500',
        'https://picsum.photos/seed/lawn1a/400/500',
        'https://picsum.photos/seed/lawn1b/400/500',
      ],
      colors: lawnColors,
      rating: 4.8,
      reviewCount: 234,
      stockMeters: 45,
      isFeatured: true,
      isNew: true,
      material: '100% Fine Lawn Cotton',
    ),
    Fabric(
      id: 'f002',
      name: 'Pure Silk Banarsi',
      category: 'Silk',
      pricePerMeter: 3500,
      description:
          'Luxurious Banarsi silk with traditional woven patterns. Perfect for bridal wear and formal occasions. Handcrafted by skilled artisans.',
      imageUrls: [
        'https://picsum.photos/seed/silk1/400/500',
        'https://picsum.photos/seed/silk1a/400/500',
        'https://picsum.photos/seed/silk1b/400/500',
      ],
      colors: silkColors,
      rating: 4.9,
      reviewCount: 189,
      isFeatured: true,
      originalPrice: 4200,
      isOnSale: true,
      material: '100% Pure Silk',
    ),
    Fabric(
      id: 'f003',
      name: 'Casual Cotton Printed',
      category: 'Cotton',
      pricePerMeter: 450,
      description:
          'Comfortable and breathable printed cotton fabric. Great for everyday wear. Machine washable and easy to care for.',
      imageUrls: [
        'https://picsum.photos/seed/cotton1/400/500',
        'https://picsum.photos/seed/cotton1a/400/500',
        'https://picsum.photos/seed/cotton1b/400/500',
      ],
      colors: cottonColors,
      rating: 4.3,
      reviewCount: 412,
      stockMeters: 200,
      isOnSale: true,
      originalPrice: 600,
      material: '100% Cotton',
    ),
    Fabric(
      id: 'f004',
      name: 'Chiffon Party Wear',
      category: 'Chiffon',
      pricePerMeter: 1200,
      description:
          'Lightweight and flowy chiffon fabric ideal for party and evening wear. Beautiful drape with a subtle shimmer.',
      imageUrls: [
        'https://picsum.photos/seed/chiffon1/400/500',
        'https://picsum.photos/seed/chiffon1a/400/500',
        'https://picsum.photos/seed/chiffon1b/400/500',
      ],
      colors: chiffonColors,
      rating: 4.6,
      reviewCount: 156,
      isFeatured: true,
      isNew: true,
      material: '100% Polyester Chiffon',
    ),
    Fabric(
      id: 'f005',
      name: 'Warm Winter Khaddar',
      category: 'Winter',
      pricePerMeter: 980,
      description:
          'Thick and cozy khaddar fabric for winter season. Traditional Pakistani textile with modern prints. Perfect for shalwar kameez.',
      imageUrls: [
        'https://picsum.photos/seed/winter1/400/500',
        'https://picsum.photos/seed/winter1a/400/500',
      ],
      colors: winterColors,
      rating: 4.7,
      reviewCount: 298,
      isFeatured: true,
      material: 'Cotton-Wool Blend',
    ),
    Fabric(
      id: 'f006',
      name: 'Linen Classic Stripe',
      category: 'Linen',
      pricePerMeter: 750,
      description:
          'Natural linen fabric with classic stripe pattern. Ideal for kurtas and summer outfits. Breathable and eco-friendly.',
      imageUrls: [
        'https://picsum.photos/seed/linen1/400/500',
        'https://picsum.photos/seed/linen1a/400/500',
      ],
      colors: cottonColors,
      rating: 4.4,
      reviewCount: 87,
      material: '100% Natural Linen',
    ),
    Fabric(
      id: 'f007',
      name: 'Designer Velvet Royal',
      category: 'Designer',
      pricePerMeter: 2800,
      description:
          'Premium velvet fabric with a rich, luxurious feel. Perfect for formal outfits and winter bridal wear. Deep, lustrous colors.',
      imageUrls: [
        'https://picsum.photos/seed/velvet1/400/500',
        'https://picsum.photos/seed/velvet1a/400/500',
        'https://picsum.photos/seed/velvet1b/400/500',
      ],
      colors: silkColors,
      rating: 4.9,
      reviewCount: 62,
      isFeatured: true,
      originalPrice: 3500,
      isOnSale: true,
      material: 'Pure Velvet',
    ),
    Fabric(
      id: 'f008',
      name: 'Organza Bridal',
      category: 'Designer',
      pricePerMeter: 1800,
      description:
          'Elegant organza fabric with subtle gold thread work. Perfect for bridal lehengas and formal dupattas.',
      imageUrls: [
        'https://picsum.photos/seed/organza1/400/500',
        'https://picsum.photos/seed/organza1a/400/500',
      ],
      colors: chiffonColors,
      rating: 4.7,
      reviewCount: 43,
      isNew: true,
      material: 'Silk Organza',
    ),
    Fabric(
      id: 'f009',
      name: 'Cotton Voile Summer',
      category: 'Cotton',
      pricePerMeter: 380,
      description:
          'Ultra-light cotton voile perfect for hot summer days. Translucent and extremely comfortable.',
      imageUrls: [
        'https://picsum.photos/seed/voile1/400/500',
        'https://picsum.photos/seed/voile1a/400/500',
      ],
      colors: lawnColors,
      rating: 4.2,
      reviewCount: 321,
      stockMeters: 300,
      isOnSale: true,
      originalPrice: 500,
      material: '100% Cotton Voile',
    ),
    Fabric(
      id: 'f010',
      name: 'Jacquard Formal',
      category: 'Designer',
      pricePerMeter: 2200,
      description:
          'Exquisite jacquard fabric with intricate woven patterns. Perfect for formal kurtas and bandhgalas.',
      imageUrls: [
        'https://picsum.photos/seed/jacquard1/400/500',
        'https://picsum.photos/seed/jacquard1a/400/500',
      ],
      colors: winterColors,
      rating: 4.8,
      reviewCount: 78,
      isFeatured: true,
      isNew: true,
      material: 'Polyester-Cotton Jacquard',
    ),
    Fabric(
      id: 'f011',
      name: 'Khaddar Plain Premium',
      category: 'Winter',
      pricePerMeter: 650,
      description:
          'Premium plain khaddar for a classic and clean look. Great for everyday winter wear.',
      imageUrls: [
        'https://picsum.photos/seed/khaddar1/400/500',
      ],
      colors: cottonColors,
      rating: 4.5,
      reviewCount: 165,
      isOnSale: true,
      originalPrice: 850,
      material: 'Thick Khaddar',
    ),
    Fabric(
      id: 'f012',
      name: 'Georgette Floral Print',
      category: 'Chiffon',
      pricePerMeter: 950,
      description:
          'Beautiful georgette with vibrant floral prints. Lightweight and suitable for all occasions.',
      imageUrls: [
        'https://picsum.photos/seed/georgette1/400/500',
        'https://picsum.photos/seed/georgette1a/400/500',
      ],
      colors: chiffonColors,
      rating: 4.6,
      reviewCount: 203,
      isNew: true,
      material: 'Georgette',
    ),
  ];

  static List<Fabric> getByCategory(String category) {
    return allFabrics.where((f) => f.category == category).toList();
  }

  static List<Fabric> getFeatured() {
    return allFabrics.where((f) => f.isFeatured).toList();
  }

  static List<Fabric> getNewArrivals() {
    return allFabrics.where((f) => f.isNew).toList();
  }

  static List<Fabric> getOnSale() {
    return allFabrics.where((f) => f.isOnSale).toList();
  }

  static List<Fabric> search(String query) {
    final q = query.toLowerCase();
    return allFabrics
        .where(
          (f) =>
              f.name.toLowerCase().contains(q) ||
              f.category.toLowerCase().contains(q) ||
              f.description.toLowerCase().contains(q),
        )
        .toList();
  }
}
