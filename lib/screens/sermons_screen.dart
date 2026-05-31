import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

class SermonsScreen extends StatefulWidget {
  const SermonsScreen({super.key});

  @override
  State<SermonsScreen> createState() => _SermonsScreenState();
}

class _SermonsScreenState extends State<SermonsScreen> {
  String _selectedCategory = 'All';
  final TextEditingController _searchController = TextEditingController();

  static const _channelUrl = 'https://youtube.com/@revivaltv.official?si=z_d5FMgHyNRC8KjY';

  final List<String> _categories = ['All', 'ایمان', 'دعا', 'احیا', 'شفا', 'خاندان'];
  final List<String> _categoriesEn = ['All', 'Faith', 'Prayer', 'Revival', 'Healing', 'Family'];

  final List<Map<String, String>> _sermons = [
    {
      'title': 'ایمان کی طاقت',
      'titleEn': 'The Power of Faith',
      'speaker': 'Pastor Paloos Laal',
      'category': 'ایمان',
      'duration': '52 min',
      'date': 'May 25, 2026',
      'views': '4.2K',
      'thumb': 'https://images.unsplash.com/photo-1507692049790-de58290a4334?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+urdu+sermon+iman',
    },
    {
      'title': 'روح القدس میں چلنا',
      'titleEn': 'Walking in the Holy Spirit',
      'speaker': 'Pastor Paloos Laal',
      'category': 'دعا',
      'duration': '41 min',
      'date': 'May 22, 2026',
      'views': '3.1K',
      'thumb': 'https://images.unsplash.com/photo-1529070538774-1843cb3265df?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+rooh+ul+qudas+urdu',
    },
    {
      'title': 'خدا کا فضل',
      'titleEn': 'The Grace of God',
      'speaker': 'Pastor Paloos Laal',
      'category': 'ایمان',
      'duration': '38 min',
      'date': 'May 18, 2026',
      'views': '5.5K',
      'thumb': 'https://images.unsplash.com/photo-1467810563316-b5476525c0f9?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+khuda+ka+fazal+urdu',
    },
    {
      'title': 'زندگی کا پانی',
      'titleEn': 'Water of Life',
      'speaker': 'Pastor Paloos Laal',
      'category': 'شفا',
      'duration': '45 min',
      'date': 'May 15, 2026',
      'views': '2.8K',
      'thumb': 'https://images.unsplash.com/photo-1502082553048-f009c37129b9?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+urdu+shifa',
    },
    {
      'title': 'احیا کی آگ',
      'titleEn': 'Fire of Revival',
      'speaker': 'Pastor Paloos Laal',
      'category': 'احیا',
      'duration': '60 min',
      'date': 'May 11, 2026',
      'views': '7.3K',
      'thumb': 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+ahya+urdu',
    },
    {
      'title': 'مسیحی خاندان',
      'titleEn': 'The Christian Family',
      'speaker': 'Pastor Paloos Laal',
      'category': 'خاندان',
      'duration': '35 min',
      'date': 'May 8, 2026',
      'views': '1.9K',
      'thumb': 'https://images.unsplash.com/photo-1609220136736-443140cffec6?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+christian+family+urdu',
    },
    {
      'title': 'دعا جو پہاڑ ہلائے',
      'titleEn': 'Prayers That Move Mountains',
      'speaker': 'Pastor Paloos Laal',
      'category': 'دعا',
      'duration': '50 min',
      'date': 'May 4, 2026',
      'views': '3.6K',
      'thumb': 'https://images.unsplash.com/photo-1508558936510-0af1e3cccbab?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+dua+urdu+sermon',
    },
    {
      'title': 'اس کے پروں میں شفا',
      'titleEn': 'Healing in His Wings',
      'speaker': 'Pastor Paloos Laal',
      'category': 'شفا',
      'duration': '47 min',
      'date': 'May 1, 2026',
      'views': '4.8K',
      'thumb': 'https://images.unsplash.com/photo-1492176273113-2d51f47b23b0?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+shifa+urdu+sermon',
    },
    {
      'title': 'خُداوند کی محبت',
      'titleEn': 'The Love of the Lord',
      'speaker': 'Pastor Paloos Laal',
      'category': 'ایمان',
      'duration': '44 min',
      'date': 'Apr 27, 2026',
      'views': '6.1K',
      'thumb': 'https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+khudawand+ki+mohabbat+urdu',
    },
    {
      'title': 'نئی زندگی مسیح میں',
      'titleEn': 'New Life in Christ',
      'speaker': 'Pastor Paloos Laal',
      'category': 'احیا',
      'duration': '55 min',
      'date': 'Apr 24, 2026',
      'views': '5.0K',
      'thumb': 'https://images.unsplash.com/photo-1505455184862-554165e5f6ba?w=400',
      'url': 'https://www.youtube.com/results?search_query=revival+tv+pakistan+nayi+zindagi+masih+urdu',
    },
  ];

  List<Map<String, String>> get _filtered {
    return _sermons.where((s) {
      final matchCat = _selectedCategory == 'All' || s['category'] == _selectedCategory;
      final query = _searchController.text.toLowerCase();
      final matchSearch = query.isEmpty ||
          s['title']!.contains(query) ||
          s['titleEn']!.toLowerCase().contains(query) ||
          s['speaker']!.toLowerCase().contains(query);
      return matchCat && matchSearch;
    }).toList();
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          children: [
            Text('واعظ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('SERMONS', style: TextStyle(fontSize: 11, color: Colors.white54, letterSpacing: 2)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.open_in_new, color: Colors.white70),
            tooltip: 'Open Revival TV Channel',
            onPressed: () => _launch(_channelUrl),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearch(),
          _buildCategories(),
          Expanded(child: _buildSermonList()),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: 'واعظ تلاش کریں... (Search sermons)',
          hintStyle: const TextStyle(color: Colors.white38),
          prefixIcon: const Icon(Icons.search, color: Colors.white38),
          filled: true,
          fillColor: AppTheme.cardColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 52,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final selected = _selectedCategory == cat;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: selected ? AppTheme.secondaryColor : AppTheme.cardColor,
                borderRadius: BorderRadius.circular(20),
                border: selected ? null : Border.all(color: Colors.white12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    cat,
                    style: TextStyle(
                      color: selected ? Colors.white : Colors.white60,
                      fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 13,
                    ),
                  ),
                  if (index > 0) ...[
                    const SizedBox(width: 4),
                    Text(
                      _categoriesEn[index],
                      style: TextStyle(
                        color: selected ? Colors.white70 : Colors.white30,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSermonList() {
    final items = _filtered;
    if (items.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, color: Colors.white24, size: 48),
            SizedBox(height: 12),
            Text('کوئی واعظ نہیں ملا', style: TextStyle(color: Colors.white38, fontSize: 16)),
            SizedBox(height: 4),
            Text('No sermons found', style: TextStyle(color: Colors.white24, fontSize: 12)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final s = items[index];
        return GestureDetector(
          onTap: () => _launch(s['url']!),
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.accentColor.withOpacity(0.08)),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
                  child: Stack(
                    children: [
                      Image.network(
                        s['thumb']!,
                        width: 110,
                        height: 88,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 110,
                          height: 88,
                          color: AppTheme.surfaceColor,
                          child: const Icon(Icons.play_circle_outline, color: Colors.white24),
                        ),
                      ),
                      const Positioned.fill(
                        child: Center(
                          child: Icon(Icons.play_circle_filled, color: Colors.white70, size: 30),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.secondaryColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            s['category']!,
                            style: TextStyle(color: AppTheme.secondaryColor, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          s['title']!,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: TextDirection.rtl,
                        ),
                        Text(
                          s['titleEn']!,
                          style: const TextStyle(color: Colors.white38, fontSize: 11),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          s['speaker']!,
                          style: TextStyle(color: AppTheme.accentColor, fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.access_time, color: Colors.white38, size: 11),
                            const SizedBox(width: 3),
                            Text(s['duration']!, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                            const SizedBox(width: 10),
                            const Icon(Icons.remove_red_eye, color: Colors.white38, size: 11),
                            const SizedBox(width: 3),
                            Text(s['views']!, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                            const SizedBox(width: 10),
                            const Icon(Icons.calendar_today, color: Colors.white38, size: 11),
                            const SizedBox(width: 3),
                            Text(s['date']!, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Icon(Icons.chevron_right, color: Colors.white24, size: 20),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
