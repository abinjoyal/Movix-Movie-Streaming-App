import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Download Settings Screen matching Figma Screen 58.
class DownloadSettingsScreen extends StatefulWidget {
  const DownloadSettingsScreen({super.key});

  @override
  State<DownloadSettingsScreen> createState() => _DownloadSettingsScreenState();
}

class _DownloadSettingsScreenState extends State<DownloadSettingsScreen> {
  bool _wifiOnly = true;

  void _showDeleteDialog(String title, String message, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor:
            context.isDarkMode ? const Color(0xFF1E202B) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryRed,
          ),
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              onConfirm();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryRed,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showQualityPicker(String title, List<String> options) {
    showModalBottomSheet(
      context: context,
      backgroundColor:
          context.isDarkMode ? const Color(0xFF1B1B22) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...options.map((opt) => ListTile(
                    title: Text(opt),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      context.showSnackBar('$title set to $opt');
                    },
                  )),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Download',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        children: [
          // 1. Wi-Fi Only toggle
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Row(
              children: [
                Icon(Icons.wifi_rounded, size: 24, color: textColor),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'Wi-Fi Only',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ),
                Transform.scale(
                  scale: 0.85,
                  child: Switch(
                    value: _wifiOnly,
                    onChanged: (val) => setState(() => _wifiOnly = val),
                    activeThumbColor: AppColors.primaryRed,
                    activeTrackColor: AppColors.primaryRed.withValues(alpha: 0.4),
                  ),
                ),
              ],
            ),
          ),

          // 2. Smart Downloads
          _buildActionItem(
            icon: Icons.file_download_outlined,
            title: 'Smart Downloads',
            textColor: textColor,
            onTap: () {
              context.showSnackBar('Smart Downloads: automatically deletes watched episodes');
            },
          ),

          // 3. Video Quality
          _buildActionItem(
            icon: Icons.videocam_outlined,
            title: 'Video Quality',
            textColor: textColor,
            onTap: () => _showQualityPicker(
              'Select Video Quality',
              ['Standard (720p)', 'High (1080p)', 'Ultra HD (4K)'],
            ),
          ),

          // 4. Audio Quality
          _buildActionItem(
            icon: Icons.volume_up_outlined,
            title: 'Audio Quality',
            textColor: textColor,
            onTap: () => _showQualityPicker(
              'Select Audio Quality',
              ['Standard (Stereo)', 'Dolby Digital Plus (5.1)', 'Dolby Atmos'],
            ),
          ),

          // 5. Delete All Downloads
          _buildActionItem(
            icon: Icons.delete_outline_rounded,
            title: 'Delete All Downloads',
            textColor: textColor,
            onTap: () {
              _showDeleteDialog(
                'Delete All Downloads',
                'Are you sure you want to delete all downloaded movies from your device?',
                () => context.showSnackBar('All offline downloads removed.'),
              );
            },
          ),

          // 6. Delete Cache
          _buildActionItem(
            icon: Icons.delete_sweep_outlined,
            title: 'Delete Cache',
            textColor: textColor,
            onTap: () {
              _showDeleteDialog(
                'Clear Cache',
                'Clear 142 MB of cached movie thumbnails and temporary data?',
                () => context.showSnackBar('App cache cleared successfully.'),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem({
    required IconData icon,
    required String title,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        child: Row(
          children: [
            Icon(icon, size: 24, color: textColor),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}

