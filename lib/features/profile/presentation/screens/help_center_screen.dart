import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Help Center Screen matching Figma Screens 62, 63 & 64.
class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'General';
  String _searchQuery = '';

  final List<String> _categories = ['General', 'Account', 'Service', 'Video'];

  final List<Map<String, String>> _faqs = [
    {
      'question': 'What is Movix?',
      'answer':
          'Movix is a premium cinema-quality streaming app designed to deliver the latest movies, trending series, and offline entertainment seamlessly powered by TMDB and Supabase.',
      'category': 'General',
    },
    {
      'question': 'How to remove watchlist?',
      'answer':
          'Navigate to the My List screen from the bottom navigation bar. Tap the bookmark icon or long press any movie poster card to remove it from your personal collection.',
      'category': 'Account',
    },
    {
      'question': 'How do I subscribe to premium?',
      'answer':
          'Go to your Profile tab and tap the "Join Premium!" banner. Choose between our flexible Annual VIP or Monthly plan and tap "Subscribe Now" to unlock full HD 4K streaming.',
      'category': 'Service',
    },
    {
      'question': 'How do I can download movies?',
      'answer':
          'Open any movie details page or browse the Download screen. Tap the download icon next to any authorized movie title to save it for offline playback without network usage.',
      'category': 'Video',
    },
    {
      'question': 'How to unsubscribe from premium?',
      'answer':
          'You can manage or cancel your active subscription anytime in Profile > Premium Settings. Your premium benefits will remain active until the end of the current billing cycle.',
      'category': 'Service',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final bgColor = isDark ? AppColors.darkBackground : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1F1F1F);
    final fieldBg = isDark ? const Color(0xFF1B1B22) : const Color(0xFFF9F9FB);
    final borderColor =
        isDark ? const Color(0xFF2C2C38) : const Color(0xFFEEEEEE);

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
          'Help Center',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primaryRed,
          indicatorWeight: 3,
          labelColor: AppColors.primaryRed,
          unselectedLabelColor: Colors.grey,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          tabs: const [
            Tab(text: 'FAQ'),
            Tab(text: 'Contact us'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab 1: FAQ (Screens 62 & 63)
          _buildFaqTab(isDark, textColor, fieldBg, borderColor),

          // Tab 2: Contact Us (Screen 64)
          _buildContactUsTab(isDark, textColor, fieldBg, borderColor),
        ],
      ),
    );
  }

  Widget _buildFaqTab(
    bool isDark,
    Color textColor,
    Color fieldBg,
    Color borderColor,
  ) {
    final filteredFaqs = _faqs.where((faq) {
      final matchesCategory = _selectedCategory == 'General' ||
          faq['category'] == _selectedCategory;
      final matchesQuery = _searchQuery.isEmpty ||
          faq['question']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          faq['answer']!.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      children: [
        // 1. Horizontal Category Filter Chips
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final cat = _categories[index];
              final isSelected = _selectedCategory == cat;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = cat),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryRed
                        : (isDark
                            ? const Color(0xFF1E202B)
                            : const Color(0xFFF5F5F7)),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primaryRed
                          : Colors.transparent,
                    ),
                  ),
                  child: Text(
                    cat,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: isSelected
                          ? Colors.white
                          : (isDark ? Colors.white70 : const Color(0xFF616161)),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 18),

        // 2. Search Input Field (Screen 63)
        Container(
          decoration: BoxDecoration(
            color: fieldBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              const Icon(Icons.search_rounded, color: Colors.grey, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  style: TextStyle(color: textColor, fontSize: 14),
                  onChanged: (val) => setState(() => _searchQuery = val.trim()),
                  decoration: const InputDecoration(
                    hintText: 'Search FAQ...',
                    border: InputBorder.none,
                  ),
                ),
              ),
              if (_searchQuery.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                  child: const Icon(Icons.close_rounded,
                      color: Colors.grey, size: 18),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // 3. Expandable FAQ Accordion Cards
        ...filteredFaqs.map((faq) {
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: fieldBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor),
            ),
            child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                iconColor: AppColors.primaryRed,
                collapsedIconColor: Colors.grey,
                title: Text(
                  faq['question']!,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Text(
                      faq['answer']!,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: isDark ? Colors.white70 : const Color(0xFF616161),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildContactUsTab(
    bool isDark,
    Color textColor,
    Color fieldBg,
    Color borderColor,
  ) {
    final contacts = [
      {'title': 'Customer Service', 'icon': Icons.headset_mic_rounded},
      {'title': 'WhatsApp', 'icon': Icons.chat_rounded},
      {'title': 'Website', 'icon': Icons.language_rounded},
      {'title': 'Facebook', 'icon': Icons.facebook_rounded},
      {'title': 'Twitter', 'icon': Icons.alternate_email_rounded},
      {'title': 'Instagram', 'icon': Icons.camera_alt_rounded},
    ];

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      itemCount: contacts.length,
      separatorBuilder: (context, index) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return InkWell(
          onTap: () {
            context.showSnackBar('Connecting to ${contact['title']}...');
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: fieldBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor),
            ),
            child: Row(
              children: [
                Icon(
                  contact['icon'] as IconData,
                  color: AppColors.primaryRed,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    contact['title'] as String,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 15,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

