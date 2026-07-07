import 'package:flutter/material.dart';
import 'package:agroplus_app/utils/app_theme.dart';
import 'package:agroplus_app/widgets/custom_button.dart';
import 'package:agroplus_app/widgets/custom_text_field.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: const [
                  Text(
                    'en',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  Icon(Icons.arrow_drop_down, color: Colors.white, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter your details !!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomTextField(
                      label: 'Name*',
                      hintText: 'Your first name',
                    ),
                    const SizedBox(height: 16),

                    const CustomTextField(
                      label: 'Surname*',
                      hintText: 'Your surname',
                    ),
                    const SizedBox(height: 16),

                    const CustomTextField(
                      label: 'Email (optional)',
                      hintText: 'Your email',
                      isOptional: true,
                    ),
                    const SizedBox(height: 16),

                    const CustomTextField(
                      label: 'State*',
                      hintText: 'Your state',
                    ),
                    const SizedBox(height: 16),

                    const CustomTextField(
                      label: 'District*',
                      hintText: 'Your district',
                    ),
                    const SizedBox(height: 16),

                    const CustomTextField(
                      label: 'Region*',
                      hintText: 'Your region',
                    ),
                    const SizedBox(height: 16),

                    const CustomTextField(
                      label: 'TOWN*',
                      hintText: 'Your village',
                    ),
                    const SizedBox(height: 24),

                    CustomButton(
                      text: 'Submit',
                      backgroundColor: Colors.black,
                      onPressed: () {
                        Navigator.pushNamed(context, '/otp');
                      },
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
}
