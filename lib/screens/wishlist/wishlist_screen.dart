import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../models/fabric_data.dart';
import '../../utils/app_theme.dart';
import '../../widgets/fabric_card.dart';
import '../fabric/fabric_detail_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistProvider>(context);
    final fabrics = wishlist.getWishlistedFabrics(FabricData.allFabrics);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
      ),
      body: fabrics.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: AppTheme.textHint),
                  SizedBox(height: 16),
                  Text('Your wishlist is empty', style: TextStyle(fontSize: 18, color: AppTheme.textSecondary)),
                ],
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
                  MaterialPageRoute(builder: (_) => FabricDetailScreen(fabric: fabrics[i])),
                ),
              ),
            ),
    );
  }
}
