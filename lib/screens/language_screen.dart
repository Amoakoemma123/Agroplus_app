import 'package:agroplus_app/utils/app_theme.dart';
import 'package:agroplus_app/utils/asset_paths.dart';
import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({Key? key}) : super(key: key);

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selectedLanguage = 'English';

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
              // Bottom image
              Positioned(
                left: 0,
                width: MediaQuery.of(context).size.width,
                bottom: 0,
                height: 271,
                child: Image.asset(
                  AssetPaths.languageBottomImage,
                  width: MediaQuery.of(context).size.width,
                  height: 271,
                  fit: BoxFit.cover,
                ),
              ),

              // Top green background
              Positioned(
                left: 0,
                width: MediaQuery.of(context).size.width,
                top: 0,
                height: 378,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 378,
                  decoration: BoxDecoration(color: AppTheme.primaryColor),
                ),
              ),

              // Back button
              Positioned(
                left: 25,
                width: 45.783,
                top: 45,
                height: 35,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Image.asset(
                    AssetPaths.backButton,
                    width: 45.783,
                    height: 35,
                  ),
                ),
              ),

              // Logo image
              Positioned(
                left: 95,
                width: 200,
                top: 82,
                height: 200,
                child: Image.asset(
                  AssetPaths.appLogo,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),

              // Language selection card
              Positioned(
                left: 26,
                width: 340,
                top: 282,
                height: 297,
                child: Stack(
                  children: [
                    // Card background
                    Positioned(
                      left: 0,
                      width: 340,
                      top: 0,
                      height: 297,
                      child: Container(
                        width: 340,
                        height: 297,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x3F000000),
                              offset: Offset(0, 4),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Title text
                    Positioned(
                      left: 11,
                      top: 44,
                      child: Text(
                        'Please, Select your language!!',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: 20,
                          color: AppTheme.textColor,
                          fontFamily: AppTheme.titleFont,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // Next button
                    Positioned(
                      left: 60,
                      width: 220,
                      top: 191,
                      height: 60,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/registration');
                        },
                        child: Container(
                          width: 220,
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            borderRadius: BorderRadius.circular(10),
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
                              'Next',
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

                    // Language option
                    Positioned(
                      left: 18,
                      width: 102,
                      top: 91,
                      height: 27,
                      child: Row(
                        children: [
                          Image.asset(
                            selectedLanguage == 'English'
                                ? AssetPaths.radioButtonSelected
                                : AssetPaths.radioButtonUnselected,
                            width: 20,
                            height: 20,
                          ),
                          const SizedBox(width: 17),
                          Text(
                            'English',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              decoration: TextDecoration.none,
                              fontSize: 18,
                              color: AppTheme.textColor,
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
            ],
          ),
        ),
      ),
    );
  }
}
