import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/colors/app_colors.dart';
import '../../domain/entities/movie_details.dart';

class _ShareTarget {
  final String label;
  final IconData icon;
  final Color color;

  const _ShareTarget({
    required this.label,
    required this.icon,
    required this.color,
  });
}

const List<_ShareTarget> _shareTargets = [
  _ShareTarget(
    label: 'WhatsApp',
    icon: Icons.chat_rounded,
    color: Color(0xFF25D366),
  ),
  _ShareTarget(
    label: 'Twitter',
    icon: Icons.alternate_email_rounded,
    color: Color(0xFF1DA1F2),
  ),
  _ShareTarget(
    label: 'Facebook',
    icon: Icons.facebook_rounded,
    color: Color(0xFF1877F2),
  ),
  _ShareTarget(
    label: 'Instagram',
    icon: Icons.camera_alt_rounded,
    color: Color(0xFFE1306C),
  ),
  _ShareTarget(
    label: 'Yahoo',
    icon: Icons.mail_outline_rounded,
    color: Color(0xFF6001D2),
  ),
  _ShareTarget(
    label: 'Chat',
    icon: Icons.forum_rounded,
    color: Color(0xFF0084FF),
  ),
  _ShareTarget(
    label: 'WeChat',
    icon: Icons.wechat_rounded,
    color: Color(0xFF07C160),
  ),
  _ShareTarget(
    label: 'Copy Link',
    icon: Icons.link_rounded,
    color: Color(0xFF111827),
  ),
];

/// Presents the "Send to" bottom sheet matching Figma Screen 35.
Future<void> showShareMovieSheet(
  BuildContext context,
  MovieDetails movie, {
  bool isTvShow = false,
}) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final sheetBg = isDark ? AppColors.darkSurface : AppColors.lightSurface;
  final textPrimary =
      isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
  final textSecondary =
      isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
  final dividerColor =
      isDark ? AppColors.darkDivider : AppColors.lightDivider;

  final shareUrl = isTvShow
      ? 'https://www.tvmaze.com/shows/${movie.id}'
      : 'https://www.themoviedb.org/movie/${movie.id}';
  final shareSummary =
      '${movie.title} (${movie.releaseYear}) • ★ ${movie.formattedRating}\n$shareUrl';

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: sheetBg,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: textSecondary.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Send to',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 14),
              Divider(height: 1, color: dividerColor),
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _shareTargets.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (_, index) {
                  final target = _shareTargets[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () async {
                      await Clipboard.setData(
                        ClipboardData(text: shareSummary),
                      );
                      if (sheetContext.mounted) {
                        Navigator.of(sheetContext).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              target.label == 'Copy Link'
                                  ? 'Link copied to clipboard.'
                                  : 'Movie link copied to share via ${target.label}.',
                            ),
                          ),
                        );
                      }
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: target.color,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            target.icon,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          target.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}

