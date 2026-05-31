import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/sermon_card.dart';
import '../widgets/live_badge.dart';
import '../services/notification_service.dart';
import '../data/urdu_verses.dart';
import '../data/geets_data.dart';
import 'notifications_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroBanner(context),
            _buildAnnouncementBanner(context),
            _buildFeaturedSermons(context),
            _buildUpcomingEvents(context),
            _buildVerseOfDay(context),
            _buildGeetsPreview(context),
            _buildConnectSection(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroBanner(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 300,
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                'https://images.unsplash.com/photo-1510519133418-6936ad252415?w=800',
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.8),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'REVIVAL TV',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3,
                    ),
                  ),
                  Row(
                    children: [
                      _NotificationBell(),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.secondaryColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.circle, color: Colors.white, size: 8),
                            SizedBox(width: 4),
                            Text(
                              'LIVE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const LiveBadge(),
                const SizedBox(height: 8),
                const Text(
                  'Sunday Morning Revival',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                  ),
                ),
                const Text(
                  'Pastor Paloos Laal',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => _launchURL('https://youtube.com/@revivaltv.official?si=z_d5FMgHyNRC8KjY'),
                  icon: const Icon(Icons.play_circle_filled, size: 20),
                  label: const Text('WATCH LIVE', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnnouncementBanner(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A3A2A), Color(0xFF0D2419)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFF2ECC71).withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(color: Color(0xFF2ECC71).withOpacity(0.08), blurRadius: 16, offset: Offset(0, 4)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2ECC71).withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.phone_in_talk, color: Color(0xFF2ECC71), size: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '۲۴/۷ دعا لائن',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                        textDirection: TextDirection.rtl,
                      ),
                      Text(
                        '24/7 PRAYER LINE',
                        style: TextStyle(color: Color(0xFF2ECC71), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2ECC71).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 7, height: 7, decoration: const BoxDecoration(color: Color(0xFF2ECC71), shape: BoxShape.circle)),
                      const SizedBox(width: 5),
                      const Text('LIVE', style: TextStyle(color: Color(0xFF2ECC71), fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.25),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                children: [
                  Text(
                    '+92 304 447 2003',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 2),
                  Text(
                    'ابھی کال کریں — We pray with you anytime',
                    style: TextStyle(color: Colors.white54, fontSize: 11),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _launchURL('https://wa.me/923044472003?text=السلام علیکم! میں دعا کی درخواست کرنا چاہتا ہوں۔'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF25D366),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat, color: Colors.white, size: 18),
                          SizedBox(width: 6),
                          Text('WhatsApp', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _launchURL('tel:+923044472003'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2ECC71),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.call, color: Colors.white, size: 18),
                          SizedBox(width: 6),
                          Text('Call Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedSermons(BuildContext context) {
    const channelUrl = 'https://youtube.com/@revivaltv.official?si=z_d5FMgHyNRC8KjY';
    final sermons = [
      {
        'title': 'ایمان کی طاقت',
        'subtitle': 'The Power of Faith',
        'speaker': 'Pastor Paloos Laal',
        'duration': '52 min',
        'thumb': 'https://images.unsplash.com/photo-1507692049790-de58290a4334?w=400',
        'url': 'https://www.youtube.com/results?search_query=revival+tv+urdu+sermon+iman+ki+taqat',
      },
      {
        'title': 'روح القدس میں چلنا',
        'subtitle': 'Walking in the Spirit',
        'speaker': 'Pastor Paloos Laal',
        'duration': '41 min',
        'thumb': 'https://images.unsplash.com/photo-1529070538774-1843cb3265df?w=400',
        'url': 'https://www.youtube.com/results?search_query=revival+tv+urdu+rooh+ul+qudas',
      },
      {
        'title': 'خدا کا فضل',
        'subtitle': 'Grace of God',
        'speaker': 'Pastor Paloos Laal',
        'duration': '38 min',
        'thumb': 'https://images.unsplash.com/photo-1467810563316-b5476525c0f9?w=400',
        'url': 'https://www.youtube.com/results?search_query=revival+tv+urdu+khuda+ka+fazal',
      },
      {
        'title': 'زندگی کا پانی',
        'subtitle': 'Water of Life',
        'speaker': 'Pastor Paloos Laal',
        'duration': '45 min',
        'thumb': 'https://images.unsplash.com/photo-1502082553048-f009c37129b9?w=400',
        'url': 'https://www.youtube.com/results?search_query=revival+tv+urdu+zindagi+ka+pani',
      },
      {
        'title': 'احیا کی آگ',
        'subtitle': 'Fire of Revival',
        'speaker': 'Pastor Paloos Laal',
        'duration': '60 min',
        'thumb': 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400',
        'url': 'https://www.youtube.com/results?search_query=revival+tv+urdu+ahya',
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'نمایاں واعظ',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    'Featured Sermons',
                    style: TextStyle(fontSize: 12, color: Colors.white38),
                  ),
                ],
              ),
              TextButton(
                onPressed: () => _launchURL(channelUrl),
                child: const Text('See All', style: TextStyle(color: AppTheme.secondaryColor)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 210,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: sermons.length,
              itemBuilder: (context, index) {
                final s = sermons[index];
                return SermonCard(
                  title: s['title']!,
                  subtitle: s['subtitle']!,
                  speaker: s['speaker']!,
                  duration: s['duration']!,
                  thumbnailUrl: s['thumb']!,
                  youtubeUrl: s['url']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingEvents(BuildContext context) {
    final events = [
      {'day': 'SUN', 'date': '1', 'title': 'Sunday Service', 'time': '9:00 AM & 11:00 AM'},
      {'day': 'WED', 'date': '4', 'title': 'Midweek Bible Study', 'time': '7:00 PM'},
      {'day': 'FRI', 'date': '6', 'title': 'Revival Night', 'time': '7:00 PM'},
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Upcoming Events',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          ...events.map((e) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppTheme.secondaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(e['day']!, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                      Text(e['date']!, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, height: 1.1)),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.access_time, color: Colors.white54, size: 14),
                          const SizedBox(width: 4),
                          Text(e['time']!, style: const TextStyle(color: Colors.white54, fontSize: 13)),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.white38),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildVerseOfDay(BuildContext context) {
    final verse = UrduVerses.getTodaysVerse();
    final now = DateTime.now();
    final dayLabel = '${now.day}/${now.month}/${now.year}';

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.cardColor, AppTheme.surfaceColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accentColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_stories, color: AppTheme.accentColor, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'آج کی آیت',
                    style: TextStyle(
                      color: AppTheme.accentColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.calendar_today, color: Colors.white38, size: 12),
                  const SizedBox(width: 4),
                  Text(
                    dayLabel,
                    style: const TextStyle(color: Colors.white38, fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'VERSE OF THE DAY • URDU',
            style: TextStyle(
              color: AppTheme.accentColor.withOpacity(0.6),
              fontSize: 10,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '\u201c${verse.text}\u201d',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              height: 2.0,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '— ${verse.referenceUrdu}',
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  color: AppTheme.accentColor,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                verse.reference,
                style: const TextStyle(color: Colors.white38, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGeetsPreview(BuildContext context) {
    final featured = GeetsData.allGeets.take(4).toList();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.music_note, color: AppTheme.accentColor, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'اردو گیت',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {},
                child: const Text('See All', style: TextStyle(color: AppTheme.secondaryColor)),
              ),
            ],
          ),
          const Text(
            'Urdu Christian Geets',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
          const SizedBox(height: 12),
          ...featured.map((g) => _buildMiniGeetTile(g)),
          const SizedBox(height: 8),
          _buildArtistChips(),
        ],
      ),
    );
  }

  Widget _buildMiniGeetTile(Geet g) {
    return GestureDetector(
      onTap: () => _launchURL(g.youtubeUrl),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    g.thumbnailUrl,
                    width: 72,
                    height: 50,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 72, height: 50,
                      color: AppTheme.surfaceColor,
                      child: const Icon(Icons.music_note, color: Colors.white24, size: 20),
                    ),
                  ),
                ),
                const Positioned.fill(
                  child: Center(
                    child: Icon(Icons.play_circle_filled, color: Colors.white70, size: 22),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    g.titleUrdu,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(g.artistUrdu, textDirection: TextDirection.rtl, style: const TextStyle(color: AppTheme.accentColor, fontSize: 12)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(g.duration, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                const SizedBox(height: 4),
                const FaIcon(FontAwesomeIcons.youtube, color: Colors.red, size: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArtistChips() {
    final artists = GeetsData.artists;
    return Row(
      children: artists.map((a) => Expanded(
        child: GestureDetector(
          onTap: () => _launchURL(a.channelUrl),
          child: Container(
            margin: EdgeInsets.only(right: artists.indexOf(a) < artists.length - 1 ? 8 : 0),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.cardColor, AppTheme.surfaceColor],
              ),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.accentColor.withOpacity(0.2)),
            ),
            child: Column(
              children: [
                const Icon(Icons.person, color: AppTheme.accentColor, size: 18),
                const SizedBox(height: 4),
                Text(
                  a.nameUrdu,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      )).toList(),
    );
  }

  Widget _buildConnectSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Text(
            'Connect With Us',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _socialButton(FontAwesomeIcons.whatsapp, Colors.green, 'WhatsApp', () => _launchURL('https://wa.me/123456789')),
              _socialButton(FontAwesomeIcons.facebook, const Color(0xFF1877F2), 'Facebook', () => _launchURL('https://facebook.com/revivaltv')),
              _socialButton(FontAwesomeIcons.youtube, Colors.red, 'YouTube', () => _launchURL('https://youtube.com/revivaltv')),
              _socialButton(FontAwesomeIcons.tiktok, Colors.white, 'TikTok', () => _launchURL('https://tiktok.com/@revivaltv')),
              _socialButton(Icons.language, AppTheme.accentColor, 'Website', () => _launchURL('https://revivaltv.org')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialButton(dynamic icon, Color color, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.5)),
            ),
            child: Center(
              child: icon is IconData
                  ? Icon(icon, color: color, size: 20)
                  : FaIcon(icon, color: color, size: 20),
            ),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.white60, fontSize: 10)),
        ],
      ),
    );
  }
}

class _NotificationBell extends StatelessWidget {
  _NotificationBell();

  final _service = NotificationService.instance;

  @override
  Widget build(BuildContext context) {
    final hasPermission = _service.hasPermission;
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const NotificationsScreen()),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.notifications_outlined, color: Colors.white, size: 20),
          ),
          if (!hasPermission)
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: AppTheme.secondaryColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
