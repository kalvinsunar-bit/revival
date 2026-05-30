import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/live_badge.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  void _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LIVE'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.secondaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.circle, color: Colors.white, size: 8),
                  SizedBox(width: 4),
                  Text('ON AIR', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildVideoPlayer(context),
            _buildStreamInfo(context),
            _buildSchedule(context),
            _buildPreviousStreams(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoPlayer(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      color: Colors.black,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1510519133418-6936ad252415?w=800',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Container(color: Colors.black54),
          GestureDetector(
            onTap: () => _launchURL('https://youtube.com/revivaltv'),
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppTheme.secondaryColor,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: AppTheme.secondaryColor.withOpacity(0.5), blurRadius: 20)],
              ),
              child: const Icon(Icons.play_arrow, color: Colors.white, size: 40),
            ),
          ),
          const Positioned(
            top: 12,
            left: 12,
            child: LiveBadge(),
          ),
          Positioned(
            bottom: 12,
            left: 12,
            right: 12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sunday Morning Revival', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                    Text('Pastor John Doe', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.remove_red_eye, color: Colors.white70, size: 16),
                    const SizedBox(width: 4),
                    const Text('1.2K', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreamInfo(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sunday Morning Revival',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text('Pastor John Doe • Revival Church International', style: TextStyle(color: Colors.white60)),
          const SizedBox(height: 16),
          Row(
            children: [
              _actionButton(Icons.thumb_up_outlined, 'Like', () {}),
              const SizedBox(width: 12),
              _actionButton(Icons.share_outlined, 'Share', () => _launchURL('https://revivaltv.org')),
              const SizedBox(width: 12),
              _actionButton(Icons.notifications_outlined, 'Notify', () {}),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () => _launchURL('https://youtube.com/revivaltv'),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: const Text('Watch on YouTube'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: Colors.white70, size: 24),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildSchedule(BuildContext context) {
    final schedule = [
      {'day': 'Sunday', 'time': '9:00 AM & 11:00 AM', 'label': 'Sunday Service', 'live': true},
      {'day': 'Wednesday', 'time': '7:00 PM', 'label': 'Midweek Bible Study', 'live': false},
      {'day': 'Friday', 'time': '7:00 PM', 'label': 'Revival Night', 'live': false},
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Broadcast Schedule', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...schedule.map((s) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(10),
              border: s['live'] == true
                  ? Border.all(color: AppTheme.secondaryColor.withOpacity(0.5))
                  : null,
            ),
            child: Row(
              children: [
                const Icon(Icons.broadcast_on_personal, color: AppTheme.secondaryColor, size: 18),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s['label'] as String, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text('${s['day']} • ${s['time']}', style: const TextStyle(color: Colors.white54, fontSize: 12)),
                    ],
                  ),
                ),
                if (s['live'] == true)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.secondaryColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text('LIVE NOW', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildPreviousStreams(BuildContext context) {
    final streams = [
      {'title': 'Friday Revival Night', 'date': 'May 23, 2026', 'views': '3.4K'},
      {'title': 'Midweek Bible Study', 'date': 'May 20, 2026', 'views': '1.8K'},
      {'title': 'Sunday Service', 'date': 'May 18, 2026', 'views': '5.1K'},
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Previous Streams', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...streams.map((s) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 100,
                    height: 60,
                    color: AppTheme.cardColor,
                    child: const Icon(Icons.play_circle_outline, color: Colors.white38, size: 30),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, color: Colors.white54, size: 12),
                          const SizedBox(width: 4),
                          Text(s['date']!, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                          const SizedBox(width: 12),
                          const Icon(Icons.remove_red_eye, color: Colors.white54, size: 12),
                          const SizedBox(width: 4),
                          Text(s['views']!, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.play_arrow, color: AppTheme.secondaryColor),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
