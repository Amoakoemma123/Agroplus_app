import 'package:flutter/material.dart';
import 'package:agroplus_app/utils/app_theme.dart';

class DiagnosisScreen extends StatefulWidget {
  const DiagnosisScreen({Key? key}) : super(key: key);

  @override
  State<DiagnosisScreen> createState() => _DiagnosisScreenState();
}

class _DiagnosisScreenState extends State<DiagnosisScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isHealthy = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'diagnosis',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                tabs: const [Tab(text: 'Healthy'), Tab(text: 'Infected')],
                onTap: (index) {
                  setState(() {
                    _isHealthy = index == 0;
                  });
                },
              ),
            ),
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildDiagnosisReport(
              isHealthy: true,
              plantName: 'Corn(Zea mays)',
              imageUrl: 'https://via.placeholder.com/300',
            ),
            _buildDiagnosisReport(
              isHealthy: false,
              plantName: 'Tomato',
              imageUrl: 'https://via.placeholder.com/300',
              disease: 'bacteria',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiagnosisReport({
    required bool isHealthy,
    required String plantName,
    required String imageUrl,
    String? disease,
  }) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppTheme.primaryColor,
                    radius: 12,
                    child: const Text(
                      '1',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Diagnosis Report',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              const Icon(Icons.more_horiz),
            ],
          ),
          const SizedBox(height: 24),

          // Result section
          Row(
            children: [
              CircleAvatar(
                backgroundColor: isHealthy ? Colors.green : Colors.red,
                radius: 12,
                child: Icon(
                  isHealthy ? Icons.check : Icons.close,
                  color: Colors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Result',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Plant name and status
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color:
                  isHealthy
                      ? Colors.green.withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  plantName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isHealthy
                      ? 'Your plant is healthy.'
                      : 'Your plant is infected by $disease.',
                  style: TextStyle(
                    color: isHealthy ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Plant image
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Recommendations section
          Row(
            children: [
              CircleAvatar(
                backgroundColor: AppTheme.primaryColor,
                radius: 12,
                child: const Text(
                  '2',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Recommendations',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Tips
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline,
                color: AppTheme.primaryColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'Tips',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Recommendations list
          if (isHealthy) ...[
            _buildRecommendationItem(
              text: 'Ensure plants receive 6-8 hours of direct sunlight daily.',
            ),
            _buildRecommendationItem(
              text:
                  'The moisture level of your soil should be maintained consistently.',
            ),
            _buildRecommendationItem(
              text:
                  'Apply fertilizer as per the regular schedule to keep your plant healthy.',
            ),
            _buildRecommendationItem(
              text:
                  'Check regularly for pests and diseases to catch any issues early.',
            ),
          ] else ...[
            _buildRecommendationItem(
              text: 'Remove infected leaves and dispose of them properly.',
            ),
            _buildRecommendationItem(
              text:
                  'Apply appropriate fungicide or bactericide as recommended.',
            ),
            _buildRecommendationItem(
              text: 'Improve air circulation around plants to reduce humidity.',
            ),
            _buildRecommendationItem(
              text:
                  'Sanitize gardening tools to prevent spreading the infection.',
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRecommendationItem({required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: AppTheme.primaryColor, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
