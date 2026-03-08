import 'package:flutter/material.dart';
import '../../models/fabric_model.dart';
import '../../models/fabric_data.dart';
import '../../utils/app_theme.dart';
import '../../widgets/fabric_card.dart';
import 'fabric_detail_screen.dart';

class FabricListingScreen extends StatefulWidget {
  final String category;
  final String? filter;

  const FabricListingScreen({super.key, required this.category, this.filter});

  @override
  State<FabricListingScreen> createState() => _FabricListingScreenState();
}

class _FabricListingScreenState extends State<FabricListingScreen> {
  late List<Fabric> fabrics;
  String _sortBy = 'Popularity';
  String _selectedColor = 'All';

  @override
  void initState() {
    super.initState();
    _loadFabrics();
  }

  void _loadFabrics() {
    if (widget.category == 'All') {
      if (widget.filter == 'New') {
        fabrics = FabricData.getNewArrivals();
      } else if (widget.filter == 'Sale') {
        fabrics = FabricData.getOnSale();
      } else {
        fabrics = FabricData.allFabrics.toList();
      }
    } else {
      fabrics = FabricData.getByCategory(widget.category);
    }
  }

  void _applySorting() {
    switch (_sortBy) {
      case 'Price: Low to High':
        fabrics.sort((a, b) => a.pricePerMeter.compareTo(b.pricePerMeter));
        break;
      case 'Price: High to Low':
        fabrics.sort((a, b) => b.pricePerMeter.compareTo(a.pricePerMeter));
        break;
      case 'Trending':
        fabrics.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
        break;
      default:
        // Default Popularity (based on rating * review)
        fabrics.sort((a, b) =>
            (b.rating * b.reviewCount).compareTo(a.rating * a.reviewCount));
    }
    setState(() {});
  }

  void _showFilterModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setStateModal) {
          return Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: AppTheme.dividerColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Sort By',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    'Popularity',
                    'Price: Low to High',
                    'Price: High to Low',
                    'Trending'
                  ]
                      .map((sort) => ChoiceChip(
                            label: Text(sort),
                            selected: _sortBy == sort,
                            onSelected: (val) {
                              setStateModal(() => _sortBy = sort);
                            },
                          ))
                      .toList(),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _applySorting();
                      Navigator.pop(ctx);
                    },
                    child: const Text('Apply Filters'),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category == 'All' ? (widget.filter ?? 'All Fabrics') : widget.category),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: _showFilterModal,
          ),
        ],
      ),
      body: fabrics.isEmpty
          ? const Center(
              child: Text(
                'No fabrics found.',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 16),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: fabrics.length,
              itemBuilder: (ctx, i) => FabricGridCard(
                fabric: fabrics[i],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FabricDetailScreen(fabric: fabrics[i]),
                  ),
                ),
              ),
            ),
    );
  }
}
