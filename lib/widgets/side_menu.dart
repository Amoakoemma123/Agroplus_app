import 'package:flutter/material.dart';
import 'package:agroplus_app/utils/app_theme.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: AppTheme.primaryColor),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Side Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
              ],
            ),
          ),
          _buildMenuItem(
            icon: Icons.category,
            title: 'Categories',
            color: Colors.blue,
          ),
          _buildMenuItem(
            icon: Icons.bookmark,
            title: 'Saved Products',
            color: Colors.orange,
          ),
          _buildMenuItem(
            icon: Icons.shopping_bag,
            title: 'Your Products',
            color: Colors.green,
          ),
          _buildMenuItem(
            icon: Icons.policy,
            title: 'Government Policies',
            color: Colors.purple,
          ),
          _buildMenuItem(
            icon: Icons.trending_up,
            title: 'Market Prices',
            color: Colors.red,
          ),
          _buildMenuItem(
            icon: Icons.workspace_premium,
            title: 'Premium',
            color: Colors.amber,
          ),
          _buildMenuItem(
            icon: Icons.facebook,
            title: 'WhatsApp',
            color: Colors.green,
          ),
          _buildMenuItem(
            icon: Icons.video_library,
            title: 'Learn from YouTube',
            color: Colors.red,
          ),
          _buildMenuItem(icon: Icons.share, title: 'Share', color: Colors.blue),
          _buildMenuItem(
            icon: Icons.cloud,
            title: 'Weather',
            color: Colors.lightBlue,
          ),
          _buildMenuItem(
            icon: Icons.calculate,
            title: 'Calculator',
            color: Colors.teal,
          ),
          _buildMenuItem(icon: Icons.help, title: 'Help', color: Colors.purple),
          _buildMenuItem(
            icon: Icons.info,
            title: 'About us',
            color: Colors.indigo,
          ),
          _buildMenuItem(
            icon: Icons.logout,
            title: 'Logout',
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        // Handle menu item tap
      },
    );
  }
}
