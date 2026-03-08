import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../home/main_screen.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String status;

  const OrderTrackingScreen({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    // Map status to step index
    int currentStep = 0;
    if (status == 'Confirmed') currentStep = 1;
    if (status == 'Shipped') currentStep = 2;
    if (status == 'Delivered') currentStep = 3;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Status'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const MainScreen()),
              (route) => false,
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: AppTheme.cardShadow, blurRadius: 20, offset: Offset(0, 5))
                ],
              ),
              child: Image.network(
                'https://picsum.photos/seed/delivery/150/150',
                width: 100,
                height: 100,
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Order Received!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your order ID is #ORD-2025-004',
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 16),
            ),
            const Spacer(),
            // Custom Timeline
            _buildTimelineStep('Order Pending', 'We have received your order', isActive: currentStep >= 0, isDone: currentStep > 0),
            _buildTimelineStep('Order Confirmed', 'Your order has been confirmed', isActive: currentStep >= 1, isDone: currentStep > 1),
            _buildTimelineStep('Order Shipped', 'Your item is out for delivery', isActive: currentStep >= 2, isDone: currentStep > 2),
            _buildTimelineStep('Delivered', 'Enjoy your new fabrics!', isActive: currentStep >= 3, isDone: currentStep > 3, isLast: true),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const MainScreen()),
                    (route) => false,
                  );
                },
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineStep(String title, String subtitle, {
    required bool isActive, 
    required bool isDone, 
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isActive ? AppTheme.primaryColor : Colors.white,
                border: Border.all(color: isActive ? AppTheme.primaryColor : AppTheme.dividerColor, width: 2),
                shape: BoxShape.circle,
              ),
              child: isDone
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : (isActive ? const Center(child: CircleAvatar(radius: 4, backgroundColor: Colors.white)) : null),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isDone ? AppTheme.primaryColor : AppTheme.dividerColor,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive ? AppTheme.textPrimary : AppTheme.textHint,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 13,
                color: isActive ? AppTheme.textSecondary : AppTheme.textHint,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ],
    );
  }
}
