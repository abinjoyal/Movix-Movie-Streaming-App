import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Notification Settings Screen matching Figma Screen 57.
class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool _generalNotification = true;
  bool _newArrival = false;
  bool _newServicesAvailable = false;
  bool _newReleasesMovie = true;
  bool _appUpdates = true;
  bool _subscription = false;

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
          'Notification',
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
          _buildToggleItem(
            title: 'General Notification',
            value: _generalNotification,
            onChanged: (val) => setState(() => _generalNotification = val),
            textColor: textColor,
          ),
          _buildToggleItem(
            title: 'New Arrival',
            value: _newArrival,
            onChanged: (val) => setState(() => _newArrival = val),
            textColor: textColor,
          ),
          _buildToggleItem(
            title: 'New Services Available',
            value: _newServicesAvailable,
            onChanged: (val) => setState(() => _newServicesAvailable = val),
            textColor: textColor,
          ),
          _buildToggleItem(
            title: 'New Releases Movie',
            value: _newReleasesMovie,
            onChanged: (val) => setState(() => _newReleasesMovie = val),
            textColor: textColor,
          ),
          _buildToggleItem(
            title: 'App Updates',
            value: _appUpdates,
            onChanged: (val) => setState(() => _appUpdates = val),
            textColor: textColor,
          ),
          _buildToggleItem(
            title: 'Subscription',
            value: _subscription,
            onChanged: (val) => setState(() => _subscription = val),
            textColor: textColor,
          ),
        ],
      ),
    );
  }

  Widget _buildToggleItem({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    required Color textColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          Transform.scale(
            scale: 0.85,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: AppColors.primaryRed,
              activeTrackColor: AppColors.primaryRed.withValues(alpha: 0.4),
              inactiveThumbColor: Colors.grey.shade400,
              inactiveTrackColor: Colors.grey.shade300,
            ),
          ),
        ],
      ),
    );
  }
}

