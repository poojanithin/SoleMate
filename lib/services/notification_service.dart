import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'hive_service.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications = 
      FlutterLocalNotificationsPlugin();

  /// Initialize the notification service
  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Request permissions
    await _requestPermissions();
  }

  /// Request notification permissions
  static Future<void> _requestPermissions() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidPlugin = _notifications.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await androidPlugin?.requestNotificationsPermission();
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      final iosPlugin = _notifications.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      await iosPlugin?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  /// Handle notification tap
  static void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap - could navigate to specific screen
    debugPrint('Notification tapped: ${response.payload}');
  }

  /// Schedule a laundry reminder
  static Future<void> scheduleLaundryReminder() async {
    if (!HiveService.getNotificationsEnabled()) return;

    final frequency = HiveService.getNotificationFrequency();
    final lastNotification = HiveService.getLastNotificationDate();
    final now = DateTime.now();

    // Check if we should send a notification
    if (lastNotification != null) {
      final daysSinceLastNotification = now.difference(lastNotification).inDays;
      if (daysSinceLastNotification < frequency) {
        return; // Too soon to send another notification
      }
    }

    const androidDetails = AndroidNotificationDetails(
      'laundry_reminder',
      'Laundry Reminders',
      channelDescription: 'Reminders to check for your missing socks',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final missingSocksCount = HiveService.getMissingSocksCount();
    final totalSocks = HiveService.getTotalSocks();

    String title = '👕 Time to find your SoleMate!';
    String body = 'You have $missingSocksCount missing socks out of $totalSocks total.';

    if (missingSocksCount == 0) {
      body = 'All your socks are paired! 🎉 Time for a fresh load?';
    } else if (missingSocksCount == 1) {
      body = 'You have 1 missing sock. Let\'s find its pair!';
    }

    await _notifications.show(
      0, // notification ID
      title,
      body,
      notificationDetails,
      payload: 'laundry_reminder',
    );

    // Update last notification date
    await HiveService.setLastNotificationDate(now);
  }

  /// Schedule a sock reunion celebration
  static Future<void> showReunionCelebration(String sockName) async {
    const androidDetails = AndroidNotificationDetails(
      'sock_reunion',
      'Sock Reunions',
      channelDescription: 'Celebrations when socks are reunited',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      1, // notification ID
      '🎉 Sock Reunion!',
      '$sockName has found its pair!',
      notificationDetails,
      payload: 'sock_reunion',
    );
  }

  /// Schedule a milestone celebration
  static Future<void> showMilestoneCelebration(int reunionCount) async {
    String title = '';
    String body = '';

    if (reunionCount == 5) {
      title = '🦸 Sock Hero!';
      body = 'You\'ve reunited 5 pairs!';
    } else if (reunionCount == 10) {
      title = '🧦 Sock Master!';
      body = '10 pairs reunited! You\'re a laundry legend!';
    } else if (reunionCount == 25) {
      title = '🧘 Laundry Zen Achieved!';
      body = '25 pairs reunited! You\'ve mastered the art of sock pairing!';
    } else if (reunionCount == 50) {
      title = '👑 Sock Royalty!';
      body = '50 pairs reunited! You are the ultimate sock whisperer!';
    } else {
      return; // No milestone for this count
    }

    const androidDetails = AndroidNotificationDetails(
      'milestone',
      'Milestones',
      channelDescription: 'Achievement notifications',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      2, // notification ID
      title,
      body,
      notificationDetails,
      payload: 'milestone',
    );
  }

  /// Cancel all notifications
  static Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  /// Cancel a specific notification
  static Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  /// Check if notifications are enabled
  static Future<bool> areNotificationsEnabled() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidPlugin = _notifications.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      return await androidPlugin?.areNotificationsEnabled() ?? false;
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      final iosPlugin = _notifications.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      final settings = await iosPlugin?.getNotificationAppLaunchDetails();
      return settings?.didNotificationLaunchApp ?? false;
    }
    return false;
  }
}
