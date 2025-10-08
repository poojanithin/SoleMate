import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/sock_model.dart';
import '../services/hive_service.dart';
import '../services/notification_service.dart';

// Socks provider - manages the list of all socks
final socksProvider = StateNotifierProvider<SocksNotifier, List<Sock>>((ref) {
  return SocksNotifier();
});

// Filter provider - manages the current filter (All, Missing, Paired)
final filterProvider = StateProvider<SockFilter>((ref) => SockFilter.all);

// Statistics provider - provides computed statistics
final statisticsProvider = Provider<SockStatistics>((ref) {
  final socks = ref.watch(socksProvider);
  return SockStatistics.fromSocks(socks);
});

// Notification settings provider
final notificationSettingsProvider = StateNotifierProvider<NotificationSettingsNotifier, NotificationSettings>((ref) {
  return NotificationSettingsNotifier();
});

enum SockFilter { all, missing, paired }

class SocksNotifier extends StateNotifier<List<Sock>> {
  SocksNotifier() : super([]) {
    _loadSocks();
  }

  void _loadSocks() {
    state = HiveService.getAllSocks();
  }

  Future<void> addSock(Sock sock) async {
    await HiveService.addSock(sock);
    _loadSocks();
  }

  Future<void> updateSock(Sock sock) async {
    await HiveService.updateSock(sock);
    _loadSocks();
  }

  Future<void> deleteSock(String id) async {
    await HiveService.deleteSock(id);
    _loadSocks();
  }

  Future<void> toggleSockPaired(String id) async {
    final sock = HiveService.getSock(id);
    if (sock != null) {
      sock.togglePaired();
      _loadSocks();
      
      // Show celebration notification if sock was paired
      if (sock.isPaired) {
        await NotificationService.showReunionCelebration(sock.name);
        
        // Check for milestones
        final totalReunions = HiveService.getTotalReunions();
        await NotificationService.showMilestoneCelebration(totalReunions);
      }
    }
  }

  List<Sock> getFilteredSocks(SockFilter filter) {
    switch (filter) {
      case SockFilter.all:
        return state;
      case SockFilter.missing:
        return state.where((sock) => !sock.isPaired).toList();
      case SockFilter.paired:
        return state.where((sock) => sock.isPaired).toList();
    }
  }
}

class NotificationSettingsNotifier extends StateNotifier<NotificationSettings> {
  NotificationSettingsNotifier() : super(NotificationSettings(
    enabled: HiveService.getNotificationsEnabled(),
    frequency: HiveService.getNotificationFrequency(),
  ));

  Future<void> setEnabled(bool enabled) async {
    await HiveService.setNotificationsEnabled(enabled);
    state = state.copyWith(enabled: enabled);
  }

  Future<void> setFrequency(int days) async {
    await HiveService.setNotificationFrequency(days);
    state = state.copyWith(frequency: days);
  }
}

class NotificationSettings {
  final bool enabled;
  final int frequency; // in days

  const NotificationSettings({
    required this.enabled,
    required this.frequency,
  });

  NotificationSettings copyWith({
    bool? enabled,
    int? frequency,
  }) {
    return NotificationSettings(
      enabled: enabled ?? this.enabled,
      frequency: frequency ?? this.frequency,
    );
  }
}

class SockStatistics {
  final int totalSocks;
  final int pairedSocks;
  final int missingSocks;
  final int totalReunions;
  final double pairingRate;

  const SockStatistics({
    required this.totalSocks,
    required this.pairedSocks,
    required this.missingSocks,
    required this.totalReunions,
    required this.pairingRate,
  });

  factory SockStatistics.fromSocks(List<Sock> socks) {
    final total = socks.length;
    final paired = socks.where((sock) => sock.isPaired).length;
    final missing = total - paired;
    final reunions = socks.fold(0, (sum, sock) => sum + sock.reunionCount);
    final rate = total > 0 ? (paired / total) : 0.0;

    return SockStatistics(
      totalSocks: total,
      pairedSocks: paired,
      missingSocks: missing,
      totalReunions: reunions,
      pairingRate: rate,
    );
  }

  String get pairingRateText {
    if (totalSocks == 0) return 'No socks yet';
    final percentage = (pairingRate * 100).round();
    return '$percentage% paired';
  }

  String get statusText {
    if (totalSocks == 0) return 'Start your sock collection!';
    if (missingSocks == 0) return 'All socks paired! 🎉';
    if (missingSocks == 1) return '1 sock missing its pair';
    return '$missingSocks socks missing their pairs';
  }
}
