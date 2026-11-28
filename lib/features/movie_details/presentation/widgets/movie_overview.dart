import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';
import '../../domain/entities/movie_details.dart';

class MovieOverview extends StatefulWidget {
  final MovieDetails movie;
  final List<CastMember> cast;

  const MovieOverview({
    super.key,
    required this.movie,
    required this.cast,
  });

  @override
  State<MovieOverview> createState() => _MovieOverviewState();
}

class _MovieOverviewState extends State<MovieOverview> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    final genresText = widget.movie.genres.isNotEmpty
        ? widget.movie.genres.join(', ')
        : 'Not categorized';
    final overviewText = widget.movie.overview.trim().isNotEmpty
        ? widget.movie.overview.trim()
        : 'No synopsis available for this title.';

    final castPreview = widget.cast
        .where((member) => !member.isDirector)
        .take(4)
        .map((member) => member.name)
        .join(', ');

    final showToggle = overviewText.length > 130;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Genre: $genresText',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          overviewText,
          maxLines: _isExpanded ? null : 3,
          overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 13,
            height: 1.45,
            color: textPrimary,
          ),
        ),
        if (_isExpanded) ...[
          if (widget.movie.director.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Director: ${widget.movie.director}',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: textSecondary,
              ),
            ),
          ],
          if (castPreview.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'Cast: $castPreview',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: textSecondary,
              ),
            ),
          ],
        ],
        if (showToggle ||
            widget.movie.director.isNotEmpty ||
            castPreview.isNotEmpty)
          Align(
            alignment: Alignment.centerLeft,
            child: InkWell(
              onTap: () => setState(() => _isExpanded = !_isExpanded),
              child: Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 2),
                child: Text(
                  _isExpanded ? 'Read Less' : 'Read More',
                  style: const TextStyle(
                    color: AppColors.primaryRed,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

