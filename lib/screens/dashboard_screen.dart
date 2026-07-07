import 'package:agroplus_app/screens/scan_plant_screen.dart';
import 'package:agroplus_app/screens/sell_product_screen.dart';
import 'package:agroplus_app/screens/short_video_screen.dart';
import 'package:agroplus_app/utils/app_theme.dart';
import 'package:agroplus_app/utils/asset_paths.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _screens = [
    const DashboardHomeScreen(),
    const ScanPlantScreen(),
    const ShortVideoScreen(),
    const SellProductScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
            child: Image.asset(AssetPaths.menuIcon, width: 40, height: 35),
          ),
        ),
        title: Image.asset(AssetPaths.appLogo, height: 45, fit: BoxFit.contain),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/profile');
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Image.asset(
                AssetPaths.userAvatar,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: AppTheme.primaryColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    'AgroPlus',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'BlackOpsOne',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The Farmer\'s Marketplace',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            _buildDrawerItem(
              icon: Icons.category,
              title: 'Categories',
              color: Colors.blue,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              icon: Icons.bookmark,
              title: 'Saved Products',
              color: Colors.orange,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/saved-products');
              },
            ),
            _buildDrawerItem(
              icon: Icons.shopping_bag,
              title: 'Your Products',
              color: Colors.green,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              icon: Icons.policy,
              title: 'Government Policies',
              color: Colors.purple,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              icon: Icons.trending_up,
              title: 'Market Prices',
              color: Colors.red,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              icon: Icons.workspace_premium,
              title: 'Premium',
              color: Colors.amber,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              icon: Icons.facebook,
              title: 'WhatsApp',
              color: Colors.green,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              icon: Icons.video_library,
              title: 'Learn from YouTube',
              color: Colors.red,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _buildDrawerItem(
              icon: Icons.logout,
              title: 'Logout',
              color: Colors.red,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/welcome-back',
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFFAFF5ED),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(0, Icons.home, 'Home'),
            _buildNavItem(1, Icons.camera_alt, 'Scan'),
            _buildNavItem(2, Icons.video_library, 'Videos'),
            _buildNavItem(3, Icons.shopping_bag, 'Products'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        width: 60,
        height: 60,
        decoration:
            isSelected
                ? BoxDecoration(
                  color: AppTheme.primaryColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryColor.withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                )
                : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.black54,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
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
      onTap: onTap,
    );
  }
}

class DashboardHomeScreen extends StatelessWidget {
  const DashboardHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 16),

            // Search bar
            Container(
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFAFF5ED),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black, width: 1),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x3F000000),
                    offset: Offset(0, 4),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 8),
                  Image.asset(
                    AssetPaths.searchIcon,
                    width: 30,
                    height: 30,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Search any categories    ',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Categories grid
            SizedBox(
              height: MediaQuery.of(context).size.height - 180,
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 18,
                  runSpacing: 18,
                  children: [
                    _buildCategoryItem(
                      context: context,
                      title: 'Pesticides',
                      imagePath: AssetPaths.pesticidesIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Crops',
                      imagePath: AssetPaths.cropsIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Nursury Plants',
                      imagePath: AssetPaths.nurseryPlantsIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Drip Pipelines',
                      imagePath: AssetPaths.dripPipelinesIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Poultry',
                      imagePath: AssetPaths.poultryIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Apiculture',
                      imagePath: AssetPaths.apicultureIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Tractors',
                      imagePath: AssetPaths.tractorsIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Rentals',
                      imagePath: AssetPaths.rentalsIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Wool',
                      imagePath: AssetPaths.woolIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Animal Food',
                      imagePath: AssetPaths.animalFoodIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Jobs for Farmer',
                      imagePath: AssetPaths.jobsIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Doctor',
                      imagePath: AssetPaths.doctorIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Schems',
                      imagePath: AssetPaths.schemsIcon,
                    ),
                    _buildCategoryItem(
                      context: context,
                      title: 'Other',
                      imagePath: AssetPaths.otherIcon,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem({
    required BuildContext context,
    required String title,
    required String imagePath,
  }) {
    return GestureDetector(
      onTap: () {
        // Navigate to category detail or product list
        Navigator.pushNamed(context, '/buy-section');
      },
      child: Container(
        width: 161,
        height: 140,
        decoration: AppTheme.categoryItemDecoration,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 90,
              height: 90,
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
