import 'package:agroplus_app/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:agroplus_app/utils/asset_paths.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showTagline;

  const AppLogo({Key? key, this.size = 120, this.showTagline = true})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF006B5E), width: 1),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Use Image.asset instead of CustomPaint for the logo
                // You can replace this with your actual logo image
                Image.asset(AssetPaths.appLogo),
                const SizedBox(height: 2),
                Text(
                  'AgroPlus',
                  style: TextStyle(
                    color: const Color(0xFF006B5E),
                    fontSize: size * 0.18,
                    fontWeight: FontWeight.bold,
                    fontFamily:
                        AppTheme.titleFont, // Use BlackOpsOne for the logo text
                  ),
                ),
                if (showTagline)
                  Text(
                    'The Farmer\'s Marketplace',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 248, 250, 250),
                      fontSize: size * 0.08,
                      fontWeight: FontWeight.w500,
                      fontFamily:
                          AppTheme.mainFont, // Use Poppins for the tagline
                    ),
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
