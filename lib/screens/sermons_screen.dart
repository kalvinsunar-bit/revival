import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SermonsScreen extends StatefulWidget {
  const SermonsScreen({super.key});

  @override
  State<SermonsScreen> createState() => _SermonsScreenState();
}

class _SermonsScreenState extends State<SermonsScreen> {
  String _selectedCategory = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _categories = ['All', 'Faith', 'Prayer', 'Revival', 'Healing', 'Family'];

  final List<Map<String, String>> _sermons = [
    {'title': 'The Power of Faith', 'speaker': 'Pastor John Doe', 'category': 'Faith', 'duration': '52 min', 'date': 'May 25, 2026', 'views': '4.2K', 'thumb': 'https://images.unsplash.com/photo-1507692049790-de58290a4334?w=400'},
    {'title': 'Walking in the Spirit', 'speaker': 'Evang. Sarah Smith', 'category': 'Prayer', 'duration': '41 min', 'date': 'May 22, 2026', 'views': '3.1K', 'thumb': 'https://images.unsplash.com/photo-1529070538774-1843cb3265df?w=400'},
    {'title': 'Grace Unmeasured', 'speaker': 'Pastor John Doe', 'category': 'Faith', 'duration': '38 min', 'date': 'May 18, 2026', 'views': '5.5K', 'thumb': 'https://images.unsplash.com/photo-1467810563316-b5476525c0f9?w=400'},
    {'title': 'Rivers of Life', 'speaker': 'Bro. Michael Lee', 'category': 'Healing', 'duration': '45 min', 'date': 'May 15, 2026', 'views': '2.8K', 'thumb': 'https://images.unsplash.com/photo-1502082553048-f009c37129b9?w=400'},
    {'title': 'Fire of Revival', 'speaker': 'Pastor John Doe', 'category': 'Revival', 'duration': '60 min', 'date': 'May 11, 2026', 'views': '7.3K', 'thumb': 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400'},
    {'title': 'The Family Altar', 'speaker': 'Evang. Sarah Smith', 'category': 'Family', 'duration': '35 min', 'date': 'May 8, 2026', 'views': '1.9K', 'thumb': 'https://images.unsplash.com/photo-1609220136736-443140cffec6?w=400'},
    {'title': 'Prayers That Move Mountains', 'speaker': 'Bro. Michael Lee', 'category': 'Prayer', 'duration': '50 min', 'date': 'May 4, 2026', 'views': '3.6K', 'thumb': 'https://images.unsplash.com/photo-1508558936510-0af1e3cccbab?w=400'},
    {'title': 'Healing in His Wings', 'speaker': 'Pastor John Doe', 'category': 'Healing', 'duration': '47 min', 'date': 'May 1, 2026', 'views': '4.8K', 'thumb': 'https://images.unsplash.com/photo-1492176273113-2d51f47b23b0?w=400'},
  ];

  List<Map<String, String>> get _filtered {
    return _sermons.where((s) {
      final matchCat = _selectedCategory == 'All' || s['category'] == _selectedCategory;
      final query = _searchController.text.toLowerCase();
      final matchSearch = query.isEmpty || s['title']!.toLowerCase().contains(query) || s['speaker']!.toLowerCase().contains(query);
      return matchCat && matchSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SERMONS')),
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
          hintText: 'Search sermons or speakers...',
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
              ),
              child: Text(
                cat,
                style: TextStyle(
                  color: selected ? Colors.white : Colors.white60,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 13,
                ),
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
            Text('No sermons found', style: TextStyle(color: Colors.white38)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final s = items[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
                child: Image.network(
                  s['thumb']!,
                  width: 110,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 110,
                    height: 80,
                    color: AppTheme.surfaceColor,
                    child: const Icon(Icons.play_circle_outline, color: Colors.white24),
                  ),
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
                        child: Text(s['category']!, style: TextStyle(color: AppTheme.secondaryColor, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 5),
                      Text(s['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14), maxLines: 2),
                      const SizedBox(height: 4),
                      Text(s['speaker']!, style: const TextStyle(color: Colors.white60, fontSize: 12)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.access_time, color: Colors.white38, size: 12),
                          const SizedBox(width: 3),
                          Text(s['duration']!, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                          const SizedBox(width: 10),
                          const Icon(Icons.remove_red_eye, color: Colors.white38, size: 12),
                          const SizedBox(width: 3),
                          Text(s['views']!, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Icon(Icons.play_circle_filled, color: AppTheme.secondaryColor, size: 30),
              ),
            ],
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
