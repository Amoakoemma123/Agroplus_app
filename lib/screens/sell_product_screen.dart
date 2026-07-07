import 'package:agroplus_app/utils/app_theme.dart';
import 'package:agroplus_app/utils/asset_paths.dart';
import 'package:agroplus_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class SellProductScreen extends StatefulWidget {
  const SellProductScreen({Key? key}) : super(key: key);

  @override
  State<SellProductScreen> createState() => _SellProductScreenState();
}

class _SellProductScreenState extends State<SellProductScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        actions: [Padding(padding: const EdgeInsets.only(right: 16.0))],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // Sell Products title
                const Text(
                  'Sell Products',
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: 'Poppins-Bold',
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 20),

                // Main image
                Image.asset(
                  AssetPaths.sellProductsIllustration,
                  width: size.width * 0.7,
                  height: size.width * 0.7,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 30),

                // Get the Best Pricing section
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Get the Best ',
                      style: TextStyle(
                        fontSize: 24,
                        fontFamily: 'Poppins-Bold',
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'Pricing.',
                      style: TextStyle(
                        fontSize: 24,
                        fontFamily: 'Poppins-ExtraBold',
                        color: AppTheme.accentColor,
                      ),
                    ),
                  ],
                ),

                // Description text
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Text(
                    'Simplify your orders, stay informed with real-time updates, and connect with experts for personalized advice.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Poppins-Light',
                      color: Colors.black.withOpacity(0.7),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Sell Now button
                SizedBox(
                  width: 150,
                  child: CustomButton(
                    text: 'Sell Now',
                    onPressed: () {
                      Navigator.pushNamed(context, '/product-categories');
                    },
                    backgroundColor: AppTheme.accentColor,
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
