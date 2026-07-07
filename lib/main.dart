import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:agroplus_app/screens/splash_screen.dart';
import 'package:agroplus_app/screens/welcome_screen.dart';
import 'package:agroplus_app/screens/language_screen.dart';
import 'package:agroplus_app/screens/auth/registration_screen.dart';
import 'package:agroplus_app/screens/details_screen.dart';
import 'package:agroplus_app/screens/auth/otp_screen.dart';
import 'package:agroplus_app/screens/welcome_back_screen.dart';
import 'package:agroplus_app/screens/auth/login_verification_screen.dart';
import 'package:agroplus_app/screens/dashboard_screen.dart';
import 'package:agroplus_app/screens/profile_screen.dart';
import 'package:agroplus_app/screens/scan_plant_screen.dart';
import 'package:agroplus_app/screens/reports_screen.dart';
import 'package:agroplus_app/screens/diagnosis_screen.dart';
import 'package:agroplus_app/screens/short_video_screen.dart';
import 'package:agroplus_app/screens/sell_product_screen.dart';
import 'package:agroplus_app/screens/product_categories_screen.dart';
import 'package:agroplus_app/screens/product_details_form_screen.dart';
import 'package:agroplus_app/screens/buy_section_screen.dart';
import 'package:agroplus_app/screens/product_detail_screen.dart';
import 'package:agroplus_app/screens/saved_products_screen.dart';
import 'package:agroplus_app/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  // Only enable Device Preview in debug mode, disable it for release builds
  final bool useDevicePreview = kDebugMode;

  if (useDevicePreview) {
    // Run with Device Preview in debug mode
    runApp(
      DevicePreview(
        enabled: true,
        tools: [...DevicePreview.defaultTools],
        builder: (context) => const MyApp(),
      ),
    );
  } else {
    // Run without Device Preview in release mode
    runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool useDevicePreview = kDebugMode;

    return MaterialApp(
      title: 'AgroPlus',
      debugShowCheckedModeBanner: false,
      // Only use Device Preview settings in debug mode
      useInheritedMediaQuery: useDevicePreview,
      locale: useDevicePreview ? DevicePreview.locale(context) : null,
      builder: useDevicePreview ? DevicePreview.appBuilder : null,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/language': (context) => const LanguageScreen(),
        '/registration': (context) => const RegistrationScreen(),
        '/details': (context) => const DetailsScreen(),
        '/otp': (context) => const OtpScreen(),
        '/welcome-back': (context) => const WelcomeBackScreen(),
        '/login-verification': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/scan-plant': (context) => const ScanPlantScreen(),
        '/reports': (context) => const ReportsScreen(),
        '/diagnosis': (context) => const DiagnosisScreen(),
        '/short-video': (context) => const ShortVideoScreen(),
        '/sell-product': (context) => const SellProductScreen(),
        '/product-categories': (context) => const ProductCategoriesScreen(),
        '/product-details-form': (context) => const ProductDetailsFormScreen(),
        '/buy-section': (context) => const BuySectionScreen(),
        '/product-detail': (context) => const ProductDetailScreen(),
        '/saved-products': (context) => const SavedProductsScreen(),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}
