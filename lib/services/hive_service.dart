import 'package:hive_flutter/hive_flutter.dart';
import '../models/sock_model.dart';

class HiveService {
  static const String _socksBoxName = 'socks';
  static const String _settingsBoxName = 'settings';
  
  static Box<Sock>? _socksBox;
  static Box<dynamic>? _settingsBox;

  /// Initialize Hive and open boxes
  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(SockAdapter());
    
    // Open boxes
    _socksBox = await Hive.openBox<Sock>(_socksBoxName);
    _settingsBox = await Hive.openBox(_settingsBoxName);
  }

  /// Get the socks box
  static Box<Sock> get socksBox {
    if (_socksBox == null) {
      throw Exception('HiveService not initialized. Call init() first.');
    }
    return _socksBox!;
  }

  /// Get the settings box
  static Box<dynamic> get settingsBox {
    if (_settingsBox == null) {
      throw Exception('HiveService not initialized. Call init() first.');
    }
    return _settingsBox!;
  }

  /// Add a new sock
  static Future<void> addSock(Sock sock) async {
    await socksBox.put(sock.id, sock);
  }

  /// Get all socks
  static List<Sock> getAllSocks() {
    return socksBox.values.toList();
  }

  /// Get socks by status
  static List<Sock> getSocksByStatus(bool isPaired) {
    return socksBox.values.where((sock) => sock.isPaired == isPaired).toList();
  }

  /// Get missing socks
  static List<Sock> getMissingSocks() {
    return getSocksByStatus(false);
  }

  /// Get paired socks
  static List<Sock> getPairedSocks() {
    return getSocksByStatus(true);
  }

  /// Get a sock by ID
  static Sock? getSock(String id) {
    return socksBox.get(id);
  }

  /// Update a sock
  static Future<void> updateSock(Sock sock) async {
    await socksBox.put(sock.id, sock);
  }

  /// Delete a sock
  static Future<void> deleteSock(String id) async {
    await socksBox.delete(id);
  }

  /// Get total reunion count
  static int getTotalReunions() {
    return socksBox.values.fold(0, (sum, sock) => sum + sock.reunionCount);
  }

  /// Get total socks count
  static int getTotalSocks() {
    return socksBox.length;
  }

  /// Get paired socks count
  static int getPairedSocksCount() {
    return getPairedSocks().length;
  }

  /// Get missing socks count
  static int getMissingSocksCount() {
    return getMissingSocks().length;
  }

  /// Clear all socks (for testing/reset)
  static Future<void> clearAllSocks() async {
    await socksBox.clear();
  }

  /// Settings methods
  static Future<void> setSetting(String key, dynamic value) async {
    await settingsBox.put(key, value);
  }

  static T? getSetting<T>(String key, {T? defaultValue}) {
    return settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  /// Notification settings
  static bool getNotificationsEnabled() {
    return getSetting<bool>('notifications_enabled', defaultValue: true) ?? true;
  }

  static Future<void> setNotificationsEnabled(bool enabled) async {
    await setSetting('notifications_enabled', enabled);
  }

  static int getNotificationFrequency() {
    return getSetting<int>('notification_frequency', defaultValue: 7) ?? 7; // 7 days default
  }

  static Future<void> setNotificationFrequency(int days) async {
    await setSetting('notification_frequency', days);
  }

  static DateTime? getLastNotificationDate() {
    final timestamp = getSetting<int>('last_notification_date');
    return timestamp != null ? DateTime.fromMillisecondsSinceEpoch(timestamp) : null;
  }

  static Future<void> setLastNotificationDate(DateTime date) async {
    await setSetting('last_notification_date', date.millisecondsSinceEpoch);
  }

  /// Close boxes (call when app is closing)
  static Future<void> close() async {
    await _socksBox?.close();
    await _settingsBox?.close();
  }
}
