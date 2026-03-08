import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../utils/app_theme.dart';
import '../../utils/app_constants.dart';
import '../auth/login_screen.dart';
import '../admin/admin_dashboard.dart';
import '../wishlist/wishlist_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AppTheme.textPrimary),
            onPressed: () {},
          )
        ],
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -50,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(color: AppTheme.cardShadow, blurRadius: 10, offset: const Offset(0, 5))
                      ],
                    ),
                    child: const CircleAvatar(
                      backgroundColor: AppTheme.backgroundColor,
                      child: Icon(Icons.person, size: 50, color: AppTheme.primaryColor),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 60),
            Text(
              app.userName ?? 'Guest User',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
            ),
            const SizedBox(height: 4),
            Text(
              app.userEmail ?? 'Login to manage profile',
              style: const TextStyle(fontSize: 14, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  _buildMenuCard(
                    children: [
                      _buildMenuItem(Icons.person_outline, 'Personal Information', () {}),
                      _buildMenuItem(Icons.location_on_outlined, 'Shipping Addresses', () {}),
                      _buildMenuItem(Icons.favorite_border, 'My Wishlist', () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistScreen()));
                      }),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(height: 16),
                  _buildMenuCard(
                    children: [
                      _buildSettingItem(
                        Icons.dark_mode_outlined,
                        'Dark Mode',
                        Switch(
                          value: app.isDarkMode,
                          onChanged: (_) => app.toggleDarkMode(),
                          activeColor: AppTheme.primaryColor,
                        ),
                      ),
                      _buildMenuItem(Icons.language_outlined, 'Language (${app.selectedLanguage})', () {
                        _showLanguageDialog(context, app);
                      }),
                      _buildMenuItem(Icons.admin_panel_settings_outlined, 'Admin Dashboard', () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminDashboard()));
                      }),
                      _buildMenuItem(Icons.info_outline, 'About Fabric Bazaar', () {}),
                    ],
                  ),
                  const SizedBox(height: 24),
                  if (app.isLoggedIn)
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.logout, color: Colors.red),
                        label: const Text('Logout', style: TextStyle(color: Colors.red)),
                        style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.red)),
                        onPressed: () {
                          app.logout();
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                            (route) => false,
                          );
                        },
                      ),
                    )
                  else
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.login, color: Colors.white),
                        label: const Text('Login'),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                          );
                        },
                      ),
                    ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: AppTheme.cardShadow, blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.textSecondary, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppTheme.textPrimary),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: AppTheme.textHint),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(IconData icon, String title, Widget trailing) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.textSecondary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppTheme.textPrimary),
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AppProvider app) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: AppConstants.languages.map((lang) {
            return RadioListTile<String>(
              title: Text(lang),
              value: lang,
              groupValue: app.selectedLanguage,
              activeColor: AppTheme.primaryColor,
              onChanged: (val) {
                app.setLanguage(val!);
                Navigator.pop(ctx);
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
