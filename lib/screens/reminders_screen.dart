import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/sock_provider.dart';
import '../theme/app_theme.dart';
import '../services/notification_service.dart';

class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationSettings = ref.watch(notificationSettingsProvider);
    final statistics = ref.watch(statisticsProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Reminders'),
        backgroundColor: AppTheme.background,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Laundry Reminders',
              style: AppTheme.headingMedium,
            ),
            const SizedBox(height: AppTheme.spacingS),
            Text(
              'Get notified when it\'s time to check for your missing socks',
              style: AppTheme.bodyLarge.copyWith(
                color: AppTheme.textLight,
              ),
            ),

            const SizedBox(height: AppTheme.spacingXL),

            // Notification Settings Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.spacingL),
              decoration: AppTheme.cardDecoration,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.notifications,
                        color: AppTheme.primary,
                        size: 24,
                      ),
                      const SizedBox(width: AppTheme.spacingS),
                      Text(
                        'Notification Settings',
                        style: AppTheme.headingSmall,
                      ),
                    ],
                  ),

                  const SizedBox(height: AppTheme.spacingL),

                  // Enable Notifications Toggle
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Enable Reminders',
                            style: AppTheme.labelLarge,
                          ),
                          Text(
                            'Get notified about your missing socks',
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.textLight,
                            ),
                          ),
                        ],
                      ),
                      Switch(
                        value: notificationSettings.enabled,
                        onChanged: (value) {
                          ref.read(notificationSettingsProvider.notifier)
                              .setEnabled(value);
                        },
                      ),
                    ],
                  ),

                  if (notificationSettings.enabled) ...[
                    const Divider(height: AppTheme.spacingXL),
                    
                    // Frequency Setting
                    Text(
                      'Reminder Frequency',
                      style: AppTheme.labelLarge,
                    ),
                    const SizedBox(height: AppTheme.spacingS),
                    Text(
                      'How often should we remind you to check for missing socks?',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingM),
                    
                    Row(
                      children: [
                        Expanded(
                          child: SegmentedButton<int>(
                            segments: const [
                              ButtonSegment(
                                value: 1,
                                label: Text('Daily'),
                                icon: Icon(Icons.today, size: 16),
                              ),
                              ButtonSegment(
                                value: 3,
                                label: Text('3 Days'),
                                icon: Icon(Icons.calendar_view_week, size: 16),
                              ),
                              ButtonSegment(
                                value: 7,
                                label: Text('Weekly'),
                                icon: Icon(Icons.date_range, size: 16),
                              ),
                            ],
                            selected: {notificationSettings.frequency},
                            onSelectionChanged: (Set<int> selection) {
                              final frequency = selection.first;
                              ref.read(notificationSettingsProvider.notifier)
                                  .setFrequency(frequency);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: AppTheme.spacingL),

            // Current Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.spacingL),
              decoration: AppTheme.cardDecoration,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: AppTheme.primary,
                        size: 24,
                      ),
                      const SizedBox(width: AppTheme.spacingS),
                      Text(
                        'Current Status',
                        style: AppTheme.headingSmall,
                      ),
                    ],
                  ),

                  const SizedBox(height: AppTheme.spacingL),

                  _buildStatusRow(
                    'Total Socks',
                    statistics.totalSocks.toString(),
                    Icons.checkroom,
                  ),
                  _buildStatusRow(
                    'Missing Socks',
                    statistics.missingSocks.toString(),
                    Icons.help_outline,
                    color: AppTheme.warning,
                  ),
                  _buildStatusRow(
                    'Paired Socks',
                    statistics.pairedSocks.toString(),
                    Icons.check_circle,
                    color: AppTheme.success,
                  ),
                  _buildStatusRow(
                    'Pairing Rate',
                    statistics.pairingRateText,
                    Icons.trending_up,
                    color: AppTheme.primary,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.spacingL),

            // Test Notification Card
            if (notificationSettings.enabled)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppTheme.spacingL),
                decoration: AppTheme.cardDecoration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.send,
                          color: AppTheme.accent,
                          size: 24,
                        ),
                        const SizedBox(width: AppTheme.spacingS),
                        Text(
                          'Test Notification',
                          style: AppTheme.headingSmall,
                        ),
                      ],
                    ),

                    const SizedBox(height: AppTheme.spacingM),

                    Text(
                      'Send a test notification to make sure everything is working correctly.',
                      style: AppTheme.bodyMedium.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),

                    const SizedBox(height: AppTheme.spacingM),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _sendTestNotification(context),
                        icon: const Icon(Icons.notifications_active),
                        label: const Text('Send Test Notification'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accent,
                          foregroundColor: AppTheme.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: AppTheme.spacingL),

            // Tips Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.spacingL),
              decoration: AppTheme.cardDecoration,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline,
                        color: AppTheme.accent,
                        size: 24,
                      ),
                      const SizedBox(width: AppTheme.spacingS),
                      Text(
                        'Tips for Better Sock Management',
                        style: AppTheme.headingSmall,
                      ),
                    ],
                  ),

                  const SizedBox(height: AppTheme.spacingM),

                  _buildTipItem(
                    '📸 Take clear photos',
                    'Good lighting and a plain background help identify your socks better.',
                  ),
                  _buildTipItem(
                    '🏷️ Use descriptive names',
                    'Names like "Blue Stripes" or "Christmas Socks" are easier to remember.',
                  ),
                  _buildTipItem(
                    '🔄 Check regularly',
                    'Mark socks as found as soon as you find their pairs.',
                  ),
                  _buildTipItem(
                    '📱 Enable notifications',
                    'Stay on top of your missing socks with regular reminders.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(String label, String value, IconData icon, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.spacingM),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: color ?? AppTheme.primary,
          ),
          const SizedBox(width: AppTheme.spacingS),
          Expanded(
            child: Text(
              label,
              style: AppTheme.bodyMedium,
            ),
          ),
          Text(
            value,
            style: AppTheme.labelLarge.copyWith(
              color: color ?? AppTheme.text,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.spacingM),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: AppTheme.spacingS),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.labelMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppTheme.spacingXS),
                Text(
                  description,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _sendTestNotification(BuildContext context) async {
    try {
      await NotificationService.scheduleLaundryReminder();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Test notification sent! 📱'),
            backgroundColor: AppTheme.success,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send notification: $e'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    }
  }
}
