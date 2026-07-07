import 'package:flutter/material.dart';
import 'package:agroplus_app/utils/app_theme.dart';
import 'package:agroplus_app/utils/asset_paths.dart';
import 'package:agroplus_app/widgets/video_player_widget.dart';

class ShortVideoScreen extends StatefulWidget {
  const ShortVideoScreen({Key? key}) : super(key: key);

  @override
  State<ShortVideoScreen> createState() => _ShortVideoScreenState();
}

class _ShortVideoScreenState extends State<ShortVideoScreen> {
  bool _isLiked = false;
  int _likeCount = 245;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'short video',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins',
          ),
        ),
      ),
      body: Stack(
        children: [
          // Video player
          VideoPlayerWidget(
            videoUrl:
                'sample-video.mp4', // This would be your actual video file
            placeholderImageUrl: AssetPaths.canolaField,
            isAsset: true,
          ),

          // Interaction buttons on the right
          Positioned(
            right: 16,
            bottom: 100,
            child: Column(
              children: [
                // Like button
                _buildInteractionButton(
                  icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                  color: _isLiked ? Colors.red : Colors.white,
                  count: _likeCount,
                  onTap: () {
                    setState(() {
                      _isLiked = !_isLiked;
                      _likeCount = _isLiked ? _likeCount + 1 : _likeCount - 1;
                    });
                  },
                ),

                // Comment button
                _buildInteractionButton(
                  icon: Icons.comment,
                  count: 32,
                  onTap: () {
                    // Show comments
                  },
                ),

                // Share button
                _buildInteractionButton(
                  icon: Icons.share,
                  count: 18,
                  onTap: () {
                    // Share video
                  },
                ),

                // Save button
                _buildInteractionButton(
                  icon: Icons.bookmark_border,
                  onTap: () {
                    // Save video
                  },
                ),
              ],
            ),
          ),

          // Bottom navigation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.black.withOpacity(0.5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildNavButton(
                    icon: Icons.home_outlined,
                    isSelected: false,
                    onTap: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/dashboard',
                        (route) => false,
                      );
                    },
                  ),
                  _buildNavButton(
                    icon: Icons.search_outlined,
                    isSelected: false,
                  ),
                  _buildNavButton(
                    icon: Icons.add_circle_outline,
                    isSelected: false,
                  ),
                  _buildNavButton(
                    icon: Icons.notifications_outlined,
                    isSelected: false,
                  ),
                  _buildNavButton(
                    icon: Icons.person_outline,
                    isSelected: false,
                    onTap: () {
                      Navigator.pushNamed(context, '/profile');
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractionButton({
    required IconData icon,
    Color color = Colors.white,
    int? count,
    VoidCallback? onTap,
  }) {
    return Column(
      children: [
        IconButton(icon: Icon(icon, color: color, size: 28), onPressed: onTap),
        if (count != null)
          Text(
            count.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontFamily: 'Poppins',
            ),
          ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildNavButton({
    required IconData icon,
    required bool isSelected,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Icon(
          icon,
          color: isSelected ? AppTheme.primaryColor : Colors.white,
          size: 24,
        ),
      ),
    );
  }
}
