import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/notification_service.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _permissionGranted = false;
  bool _liveAlerts = true;
  bool _newSermons = true;
  bool _events = true;
  bool _dailyVerse = false;
  bool _prayerRequests = false;

  final _service = NotificationService.instance;

  @override
  void initState() {
    super.initState();
    _permissionGranted = _service.hasPermission;
  }

  Future<void> _requestPermission() async {
    final granted = await _service.requestPermission();
    setState(() => _permissionGranted = granted);
    if (!granted && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Notifications blocked. Please allow them in your browser settings.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _testNotification(String type) {
    if (!_permissionGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enable notifications first'), backgroundColor: AppTheme.secondaryColor),
      );
      return;
    }
    switch (type) {
      case 'live':
        _service.sendLiveAlert('Sunday Morning Revival');
        break;
      case 'sermon':
        _service.sendSermonAlert('The Power of Faith', 'Pastor John Doe');
        break;
      case 'event':
        _service.sendEventAlert('Revival Night', '7:00 PM');
        break;
      case 'verse':
        _service.sendDailyVerse('For God so loved the world...', 'John 3:16');
        break;
      case 'prayer':
        _service.sendPrayerRequest('The Johnson Family');
        break;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Test notification sent!'), backgroundColor: Colors.green),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NOTIFICATIONS')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPermissionCard(),
            const SizedBox(height: 24),
            if (_permissionGranted) ...[
              _buildSection(
                'Broadcast Alerts',
                [
                  _NotifTile(
                    icon: Icons.live_tv,
                    iconColor: AppTheme.secondaryColor,
                    title: 'Live Service Alerts',
                    subtitle: 'Get notified the moment we go live',
                    value: _liveAlerts,
                    testKey: 'live',
                    onChanged: (v) => setState(() => _liveAlerts = v),
                    onTest: _testNotification,
                  ),
                  _NotifTile(
                    icon: Icons.video_library,
                    iconColor: Colors.blue,
                    title: 'New Sermons',
                    subtitle: 'When a new sermon is uploaded',
                    value: _newSermons,
                    testKey: 'sermon',
                    onChanged: (v) => setState(() => _newSermons = v),
                    onTest: _testNotification,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildSection(
                'Church Life',
                [
                  _NotifTile(
                    icon: Icons.calendar_today,
                    iconColor: Colors.orange,
                    title: 'Events & Announcements',
                    subtitle: 'Upcoming services, special events, cancellations',
                    value: _events,
                    testKey: 'event',
                    onChanged: (v) => setState(() => _events = v),
                    onTest: _testNotification,
                  ),
                  _NotifTile(
                    icon: Icons.auto_stories,
                    iconColor: AppTheme.accentColor,
                    title: 'Daily Verse',
                    subtitle: 'A scripture verse every morning at 8 AM',
                    value: _dailyVerse,
                    testKey: 'verse',
                    onChanged: (v) => setState(() => _dailyVerse = v),
                    onTest: _testNotification,
                  ),
                  _NotifTile(
                    icon: Icons.volunteer_activism,
                    iconColor: Colors.purple,
                    title: 'Prayer Requests',
                    subtitle: 'Be alerted when the community needs prayer',
                    value: _prayerRequests,
                    testKey: 'prayer',
                    onChanged: (v) => setState(() => _prayerRequests = v),
                    onTest: _testNotification,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSummaryCard(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionCard() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _permissionGranted
              ? [const Color(0xFF1B5E20), const Color(0xFF2E7D32)]
              : [AppTheme.secondaryColor, const Color(0xFFB03040)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            _permissionGranted ? Icons.notifications_active : Icons.notifications_off,
            color: Colors.white,
            size: 48,
          ),
          const SizedBox(height: 12),
          Text(
            _permissionGranted ? 'Notifications Enabled' : 'Enable Notifications',
            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            _permissionGranted
                ? 'You\'ll receive alerts for live services, sermons, and more.'
                : 'Stay connected. Never miss a live service or important update.',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, height: 1.5),
          ),
          if (!_permissionGranted) ...[
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _requestPermission,
              icon: const Icon(Icons.notifications),
              label: const Text('Allow Notifications', style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppTheme.secondaryColor,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
            ),
          ] else ...[
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, color: Colors.white70, size: 16),
                const SizedBox(width: 6),
                Text(
                  'Browser permission granted',
                  style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(color: AppTheme.cardColor, borderRadius: BorderRadius.circular(14)),
          child: Column(
            children: tiles.asMap().entries.map((entry) {
              final isLast = entry.key == tiles.length - 1;
              return Column(
                children: [
                  entry.value,
                  if (!isLast) const Divider(color: Colors.white12, height: 1, indent: 68),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard() {
    final active = [_liveAlerts, _newSermons, _events, _dailyVerse, _prayerRequests].where((v) => v).length;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.secondaryColor.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.tune, color: AppTheme.secondaryColor, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$active of 5 alert types enabled',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 3),
                const Text(
                  'You can change these any time from this screen.',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotifTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool value;
  final String testKey;
  final ValueChanged<bool> onChanged;
  final void Function(String) onTest;

  const _NotifTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.testKey,
    required this.onChanged,
    required this.onTest,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                if (value) ...[
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: () => onTest(testKey),
                    child: Text(
                      'Send test notification →',
                      style: TextStyle(color: iconColor, fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppTheme.secondaryColor,
          ),
        ],
      ),
    );
  }
}
