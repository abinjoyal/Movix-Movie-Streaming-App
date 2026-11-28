import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/widgets/app_cached_image.dart';

class NotificationItem {
  final String id;
  final String title;
  final String? subtitle;
  final String tag;
  final String date;
  final String imageUrl;

  const NotificationItem({
    required this.id,
    required this.title,
    this.subtitle,
    required this.tag,
    required this.date,
    required this.imageUrl,
  });
}

/// Notification feed screen matching exact Figma "24_Light_notification" reference.
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Real TMDB High-Resolution Imagery matching Figma 24 screenshot
  late List<NotificationItem> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = [
      const NotificationItem(
        id: '1',
        title: 'Stranger Things',
        subtitle: '08 Episode',
        tag: 'Update',
        date: '12/20/2024',
        imageUrl: 'https://image.tmdb.org/t/p/w500/56v2KjBlU4XaOv9rVYEQypROD7P.jpg',
      ),
      const NotificationItem(
        id: '2',
        title: 'Good Doctor Sea...',
        subtitle: '07 Episode',
        tag: 'Update',
        date: '12/19/2024',
        imageUrl: 'https://image.tmdb.org/t/p/w500/mZUtFsus3z5uN9E6hE4mFqfN4A0.jpg',
      ),
      const NotificationItem(
        id: '3',
        title: 'Avatar 2',
        subtitle: null,
        tag: 'New Release',
        date: '12/17/2024',
        imageUrl: 'https://image.tmdb.org/t/p/w500/s16H6tpK2utvwDtzZ8Qy4qm5Emw.jpg',
      ),
      const NotificationItem(
        id: '4',
        title: 'The Witcher 3',
        subtitle: '05 Episode',
        tag: 'Update',
        date: '12/15/2024',
        imageUrl: 'https://image.tmdb.org/t/p/w500/jBJWaqoSCiARWtfV0GlqHrcdidd.jpg',
      ),
      const NotificationItem(
        id: '5',
        title: 'Thor: Love & Thu...',
        subtitle: null,
        tag: 'New Release',
        date: '12/14/2024',
        imageUrl: 'https://image.tmdb.org/t/p/w500/jsoz1HlxczSuTx0mDl2h0lxy36l.jpg',
      ),
      const NotificationItem(
        id: '6',
        title: 'The Flash Season...',
        subtitle: '07 Episode',
        tag: 'Update',
        date: '12/12/2024',
        imageUrl: 'https://image.tmdb.org/t/p/w500/7I6VUdPj6tQECNHdviJkUHD2f89.jpg',
      ),
    ];
  }

  void _showMoreMenu(BuildContext context) {
    final isDark = context.isDarkMode;
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1F222A) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.settings_outlined, color: AppColors.primaryRed),
                title: const Text('Notification Preferences', style: TextStyle(fontWeight: FontWeight.w600)),
                trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
                onTap: () {
                  Navigator.pop(ctx);
                  context.push(RoutePaths.notificationSettings);
                },
              ),
              ListTile(
                leading: const Icon(Icons.mark_email_read_outlined, color: Colors.blueAccent),
                title: const Text('Mark all as read', style: TextStyle(fontWeight: FontWeight.w600)),
                onTap: () {
                  Navigator.pop(ctx);
                  context.showSnackBar('All notifications marked as read');
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                title: const Text('Clear all notifications', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.redAccent)),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() => _notifications.clear());
                  context.showSnackBar('Notifications cleared');
                },
              ),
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
    final secondaryTextColor =
        isDark ? AppColors.darkTextSecondary : const Color(0xFF757575);
    final dateColor =
        isDark ? const Color(0xFF9E9E9E) : const Color(0xFF9E9E9E);
    final badgeBgColor =
        isDark ? const Color(0xFF331418) : const Color(0xFFFEEAEB);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 24,
            color: textColor,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Notification',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.3,
            color: textColor,
          ),
        ),
        titleSpacing: 0,
        actions: [
          // Circular Outlined More Icon Button matching Figma 24
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () => _showMoreMenu(context),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDark ? const Color(0xFF383B47) : const Color(0xFFD6D6D6),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.more_horiz_rounded,
                    size: 20,
                    color: textColor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: _notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 72,
                    color: isDark ? Colors.grey.shade700 : Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No Notifications',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'You are all caught up with latest updates!',
                    style: TextStyle(
                      fontSize: 14,
                      color: secondaryTextColor,
                    ),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              physics: const BouncingScrollPhysics(),
              itemCount: _notifications.length,
              separatorBuilder: (context, index) => const SizedBox(height: 18),
              itemBuilder: (context, index) {
                final item = _notifications[index];
                return InkWell(
                  onTap: () {
                    context.showSnackBar('Opening ${item.title}...');
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Movie Thumbnail with Centered Play Button
                      Container(
                        width: 114,
                        height: 72,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: isDark
                              ? const Color(0xFF1E202B)
                              : const Color(0xFFE5E5E5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              AppCachedImage(
                                imageUrl: item.imageUrl,
                                fit: BoxFit.cover,
                                errorIconSize: 32,
                                memCacheWidth: 350,
                                memCacheHeight: 220,
                              ),

                              // Play Button Circle Overlay in Center
                              Center(
                                child: Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white.withValues(alpha: 0.88),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.28),
                                        blurRadius: 4,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.play_arrow_rounded,
                                      size: 20,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),

                      // 2. Middle Content & Right Date
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Title & Date Row
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                      letterSpacing: -0.2,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  item.date,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: dateColor,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),

                            // Optional Subtitle (e.g. "08 Episode")
                            if (item.subtitle != null && item.subtitle!.isNotEmpty) ...[
                              const SizedBox(height: 3),
                              Text(
                                item.subtitle!,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: secondaryTextColor,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],

                            const SizedBox(height: 8),

                            // Figma Pink Status Badge (Update / New Release)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: badgeBgColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                item.tag,
                                style: const TextStyle(
                                  color: AppColors.primaryRed,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
