import 'package:flutter/material.dart';
import 'package:agroplus_app/utils/app_theme.dart';
import 'package:agroplus_app/widgets/custom_button.dart';

class ProductDetailsFormScreen extends StatelessWidget {
  const ProductDetailsFormScreen({Key? key}) : super(key: key);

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
        title: const Text(
          'Product details',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title field
            _buildFormField(
              label: 'Title',
              hintText: 'Enter product title',
              prefixIcon: Icons.title,
            ),

            const SizedBox(height: 16),

            // Description field
            _buildFormField(
              label: 'Description',
              hintText: 'Enter product description',
              prefixIcon: Icons.description,
              maxLines: 3,
            ),

            const SizedBox(height: 16),

            // Current Address field
            _buildFormField(
              label: 'Current Address',
              hintText: 'Enter your address',
              prefixIcon: Icons.location_on,
            ),

            const SizedBox(height: 16),

            // Price field
            _buildFormField(
              label: 'Price',
              hintText: 'Enter price',
              prefixIcon: Icons.attach_money,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 24),

            // Upload Photos
            const Text(
              'Upload Photos',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            // Photo grid
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                _buildPhotoUploadItem(isAdd: true),
                _buildPhotoUploadItem(
                  imageUrl: 'https://via.placeholder.com/100',
                ),
                _buildPhotoUploadItem(
                  imageUrl: 'https://via.placeholder.com/100',
                ),
                _buildPhotoUploadItem(
                  imageUrl: 'https://via.placeholder.com/100',
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Submit button
            CustomButton(
              text: 'Submit',
              onPressed: () {
                // Show success dialog
                showDialog(
                  context: context,
                  builder:
                      (context) => AlertDialog(
                        title: const Text('Success'),
                        content: const Text(
                          'Your product has been successfully added.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                '/dashboard',
                                (route) => false,
                              );
                            },
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField({
    required String label,
    required String hintText,
    required IconData prefixIcon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            maxLines: maxLines,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.grey.shade400),
              prefixIcon: Icon(prefixIcon, color: AppTheme.primaryColor),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhotoUploadItem({bool isAdd = false, String? imageUrl}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child:
          isAdd
              ? const Center(
                child: Icon(
                  Icons.add_photo_alternate,
                  color: Colors.grey,
                  size: 32,
                ),
              )
              : ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(imageUrl!, fit: BoxFit.cover),
              ),
    );
  }
}
