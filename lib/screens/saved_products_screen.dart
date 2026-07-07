import 'package:flutter/material.dart';
import 'package:agroplus_app/utils/app_theme.dart';

class SavedProductsScreen extends StatelessWidget {
  const SavedProductsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Saved Products',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSavedProductItem(
            context: context,
            title: 'Organic Wheat',
            price: '₵120 / kg',
            seller: 'James Grayson',
            imageUrls: [
              'https://via.placeholder.com/100',
              'https://via.placeholder.com/100',
              'https://via.placeholder.com/100',
            ],
          ),
          _buildSavedProductItem(
            context: context,
            title: 'Fresh Tomatoes',
            price: '₵80 / kg',
            seller: 'Sarah Johnson',
            imageUrls: [
              'https://via.placeholder.com/100',
              'https://via.placeholder.com/100',
              'https://via.placeholder.com/100',
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSavedProductItem({
    required BuildContext context,
    required String title,
    required String price,
    required String seller,
    required List<String> imageUrls,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/product-detail');
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  price,
                  style: TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Seller
            Text(
              'Seller: $seller',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),

            const SizedBox(height: 16),

            // Product images
            Row(
              children:
                  imageUrls.map((url) {
                    return Container(
                      width: 80,
                      height: 80,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(url),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }).toList(),
            ),

            const SizedBox(height: 16),

            // Action buttons
            Row(
              children: [
                _buildActionButton(
                  label: 'View',
                  icon: Icons.visibility,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(width: 8),
                _buildActionButton(
                  label: 'Contact',
                  icon: Icons.phone,
                  color: Colors.green,
                ),
                const SizedBox(width: 8),
                _buildActionButton(
                  label: 'Share',
                  icon: Icons.share,
                  color: Colors.blue,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
