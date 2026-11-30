import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../providers/profile_provider.dart';

/// Language Settings Screen matching Figma Screen 60.
class LanguageScreen extends ConsumerStatefulWidget {
  const LanguageScreen({super.key});

  @override
  ConsumerState<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends ConsumerState<LanguageScreen> {
  late String _selectedLanguage;

  final List<String> _suggestedLanguages = [
    'English (US)',
    'English (UK)',
  ];

  final List<String> _allLanguages = [
    'Mandarin',
    'Hindi',
    'Spanish',
    'French',
    'Arabic',
    'Bengali',
    'Russian',
    'Indonesia',
  ];

  @override
  void initState() {
    super.initState();
    _selectedLanguage =
        ref.read(profileProvider).profile?.preferredLanguage ?? 'English (US)';
  }

  void _selectLanguage(String lang) {
    setState(() => _selectedLanguage = lang);
    ref.read(profileProvider.notifier).updateLanguage(lang);
    context.showSnackBar('Language set to $lang');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final sectionTitleColor =
        isDark ? const Color(0xFF9E9E9E) : const Color(0xFF757575);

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
          'Language',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        children: [
          // Section 1: Suggested
          Text(
            'Suggested',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: sectionTitleColor,
            ),
          ),
          const SizedBox(height: 8),

          ..._suggestedLanguages.map((lang) => _buildRadioTile(lang, textColor)),

          const SizedBox(height: 24),

          // Section 2: Language
          Text(
            'Language',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: sectionTitleColor,
            ),
          ),
          const SizedBox(height: 8),

          ..._allLanguages.map((lang) => _buildRadioTile(lang, textColor)),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildRadioTile(String lang, Color textColor) {
    final isSelected = _selectedLanguage == lang;
    return InkWell(
      onTap: () => _selectLanguage(lang),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              lang,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primaryRed : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryRed,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

