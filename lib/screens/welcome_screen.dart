import 'package:agroplus_app/utils/app_theme.dart';
import 'package:agroplus_app/utils/asset_paths.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(color: Color(0xFFE1FCF9)),
          child: Stack(
            children: [
              // Get Started button
              Positioned(
                left: 25,
                width: 340,
                top: 700,
                height: 60,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/language');
                  },
                  child: Container(
                    width: 340,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x3F000000),
                          offset: Offset(0, 4),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        'Get Started',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: 20,
                          color: Colors.white,
                          fontFamily: AppTheme.mainFont,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Main illustration
              Positioned(
                left: 25,
                width: 339,
                top: 154,
                height: 361,
                child: Image.asset(
                  AssetPaths.welcomeIllustration,
                  width: 339,
                  height: 361,
                  fit: BoxFit.cover,
                ),
              ),

              // Welcome text and tagline
              Positioned(
                left: 65,
                width: 268,
                top: 553,
                height: 120,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Welcome to the AgroPlus !',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        decoration: TextDecoration.none,
                        fontSize: 20,
                        color: AppTheme.textColor,
                        fontFamily: AppTheme.titleFont,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '"From Field to Market, Your Agri-Mart Solution!"',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        decoration: TextDecoration.none,
                        fontSize: 18,
                        color: const Color(0xCC000000),
                        fontFamily: AppTheme.mainFont,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
