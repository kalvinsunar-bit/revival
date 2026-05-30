import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  void _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  void _launchEmail(String email) async {
    final uri = Uri(scheme: 'mailto', path: email);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch email');
    }
  }

  void _launchPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch phone');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ABOUT')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildChurchHeader(),
            _buildAboutSection(),
            _buildLeadership(),
            _buildContactInfo(context),
            _buildSocialLinks(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildChurchHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.surfaceColor, AppTheme.primaryColor],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.secondaryColor,
              boxShadow: [BoxShadow(color: AppTheme.secondaryColor.withOpacity(0.4), blurRadius: 20)],
            ),
            child: const Icon(Icons.church, color: Colors.white, size: 50),
          ),
          const SizedBox(height: 16),
          const Text(
            'REVIVAL TV',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Revival Church International',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.accentColor.withOpacity(0.5)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '"Reaching the World with the Gospel"',
              style: TextStyle(color: AppTheme.accentColor, fontSize: 13, fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Who We Are', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Text(
            'Revival TV is the media ministry of Revival Church International, dedicated to broadcasting the transforming power of the Gospel to every corner of the world.\n\nFounded in 2010, we have been faithfully serving our community and the global body of Christ through live services, sermon archives, and outreach programs.\n\nWe believe in the power of prayer, the authority of God\'s Word, and the ministry of the Holy Spirit.',
            style: TextStyle(color: Colors.white70, height: 1.7, fontSize: 14),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _statBox('1000+', 'Members'),
              const SizedBox(width: 12),
              _statBox('15+', 'Years'),
              const SizedBox(width: 12),
              _statBox('50+', 'Nations'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBox(String number, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(number, style: const TextStyle(color: AppTheme.secondaryColor, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildLeadership() {
    final leaders = [
      {'name': 'Pastor John Doe', 'role': 'Senior Pastor', 'img': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200'},
      {'name': 'Evang. Sarah Smith', 'role': 'Associate Pastor', 'img': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200'},
      {'name': 'Bro. Michael Lee', 'role': 'Media Director', 'img': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200'},
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Our Leadership', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          ...leaders.map((l) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppTheme.cardColor, borderRadius: BorderRadius.circular(14)),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(l['img']!),
                  backgroundColor: AppTheme.surfaceColor,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l['name']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 3),
                      Text(l['role']!, style: const TextStyle(color: AppTheme.secondaryColor, fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildContactInfo(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Contact Us', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          _contactTile(Icons.location_on, '123 Revival Avenue, Grace City, RC 00100', () {}),
          _contactTile(Icons.phone, '+1 234 567 8900', () => _launchPhone('+12345678900')),
          _contactTile(Icons.email, 'info@revivaltv.org', () => _launchEmail('info@revivaltv.org')),
          _contactTile(Icons.language, 'www.revivaltv.org', () => _launchURL('https://revivaltv.org')),
        ],
      ),
    );
  }

  Widget _contactTile(IconData icon, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppTheme.cardColor, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.secondaryColor, size: 20),
            const SizedBox(width: 14),
            Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 14))),
            const Icon(Icons.chevron_right, color: Colors.white24, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialLinks() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Follow Us', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _socialChip(FontAwesomeIcons.whatsapp, 'WhatsApp', Colors.green, () => _launchURL('https://wa.me/123456789')),
              _socialChip(FontAwesomeIcons.facebook, 'Facebook', const Color(0xFF1877F2), () => _launchURL('https://facebook.com/revivaltv')),
              _socialChip(FontAwesomeIcons.youtube, 'YouTube', Colors.red, () => _launchURL('https://youtube.com/revivaltv')),
              _socialChip(FontAwesomeIcons.tiktok, 'TikTok', Colors.white, () => _launchURL('https://tiktok.com/@revivaltv')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialChip(IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            FaIcon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(label, style: TextStyle(color: color.withOpacity(0.8), fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
