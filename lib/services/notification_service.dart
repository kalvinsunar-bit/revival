import 'dart:js_interop';
import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;
import '../data/urdu_verses.dart';

class NotificationService {
  static NotificationService? _instance;
  static NotificationService get instance => _instance ??= NotificationService._();
  NotificationService._();

  bool get isSupported => kIsWeb;

  String get permissionStatus {
    if (!isSupported) return 'denied';
    return web.Notification.permission;
  }

  bool get hasPermission => permissionStatus == 'granted';

  Future<bool> requestPermission() async {
    if (!isSupported) return false;
    if (hasPermission) return true;
    final result = await web.Notification.requestPermission().toDart;
    return result == 'granted';
  }

  void showNotification({
    required String title,
    required String body,
    String? icon,
  }) {
    if (!isSupported || !hasPermission) return;
    final options = web.NotificationOptions(
      body: body,
      icon: icon ?? '/icons/Icon-192.png',
    );
    web.Notification(title, options);
  }

  void sendLiveAlert(String serviceName) {
    showNotification(
      title: '🔴 REVIVAL TV — Going Live!',
      body: '$serviceName is starting now. Tap to watch.',
    );
  }

  void sendSermonAlert(String sermonTitle, String speaker) {
    showNotification(
      title: '🎬 New Sermon Available',
      body: '"$sermonTitle" by $speaker',
    );
  }

  void sendEventAlert(String eventName, String time) {
    showNotification(
      title: '📅 Upcoming Event',
      body: '$eventName starts at $time',
    );
  }

  void sendDailyVerse([String? verse, String? reference]) {
    final v = UrduVerses.getTodaysVerse();
    showNotification(
      title: '📖 آج کی آیت — Verse of the Day',
      body: '"${v.text}" — ${v.referenceUrdu}',
    );
  }

  void sendPrayerRequest(String requester) {
    showNotification(
      title: '🙏 Prayer Request',
      body: '$requester needs your prayers. Join the community.',
    );
  }
}
