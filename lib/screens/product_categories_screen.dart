import 'package:flutter/material.dart';
import 'package:agroplus_app/utils/app_theme.dart';

class ProductCategoriesScreen extends StatelessWidget {
  const ProductCategoriesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0FFFC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Text(
              'AgroPlus',
              style: TextStyle(
                color: AppTheme.secondaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Choose categories to sell',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.secondaryColor,
              ),
            ),
          ),

          // Categories grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                _buildCategoryItem(
                  context: context,
                  title: 'Fruits',
                  icon: Icons.apple,
                  color: Colors.red,
                ),
                _buildCategoryItem(
                  context: context,
                  title: 'Vegetables',
                  icon: Icons.eco,
                  color: Colors.green,
                ),
                _buildCategoryItem(
                  context: context,
                  title: 'Grains',
                  icon: Icons.grain,
                  color: Colors.amber,
                ),
                _buildCategoryItem(
                  context: context,
                  title: 'Dairy',
                  icon: Icons.egg,
                  color: Colors.blue,
                ),
                _buildCategoryItem(
                  context: context,
                  title: 'Livestock',
                  icon: Icons.pets,
                  color: Colors.brown,
                ),
                _buildCategoryItem(
                  context: context,
                  title: 'Seeds',
                  icon: Icons.grass,
                  color: Colors.teal,
                ),
                _buildCategoryItem(
                  context: context,
                  title: 'Equipment',
                  icon: Icons.agriculture,
                  color: Colors.orange,
                ),
                _buildCategoryItem(
                  context: context,
                  title: 'Fertilizers',
                  icon: Icons.science,
                  color: Colors.purple,
                ),
              ],
            ),
          ),

          // Bottom navigation
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavButton(
                  icon: Icons.home_outlined,
                  isSelected: false,
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/dashboard',
                      (route) => false,
                    );
                  },
                ),
                _buildNavButton(icon: Icons.search_outlined, isSelected: false),
                _buildNavButton(
                  icon: Icons.add_circle_outline,
                  isSelected: false,
                ),
                _buildNavButton(
                  icon: Icons.notifications_outlined,
                  isSelected: false,
                ),
                _buildNavButton(
                  icon: Icons.person_outline,
                  isSelected: false,
                  onTap: () {
                    Navigator.pushNamed(context, '/profile');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem({
    BuildContext? context,
    required String title,
    required IconData icon,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        if (context != null) {
          Navigator.pushNamed(context, '/product-details-form');
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton({
    required IconData icon,
    required bool isSelected,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Icon(
          icon,
          color: isSelected ? AppTheme.primaryColor : Colors.grey,
          size: 24,
        ),
      ),
    );
  }
}
