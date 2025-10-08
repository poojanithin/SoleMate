import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/sock_provider.dart';
import '../theme/app_theme.dart';

class AchievementsScreen extends ConsumerWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statistics = ref.watch(statisticsProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Achievements'),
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
              'Your Sock Journey',
              style: AppTheme.headingMedium,
            ),
            const SizedBox(height: AppTheme.spacingS),
            Text(
              'Celebrate your sock reunions and milestones!',
              style: AppTheme.bodyLarge.copyWith(
                color: AppTheme.textLight,
              ),
            ),

            const SizedBox(height: AppTheme.spacingXL),

            // Overall Stats Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.spacingL),
              decoration: AppTheme.cardDecoration,
              child: Column(
                children: [
                  Text(
                    'Overall Statistics',
                    style: AppTheme.headingSmall,
                  ),
                  const SizedBox(height: AppTheme.spacingL),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatCircle(
                        'Total\nSocks',
                        statistics.totalSocks.toString(),
                        Icons.checkroom,
                        AppTheme.primary,
                      ),
                      _buildStatCircle(
                        'Reunions',
                        statistics.totalReunions.toString(),
                        Icons.celebration,
                        AppTheme.accent,
                      ),
                      _buildStatCircle(
                        'Success\nRate',
                        '${(statistics.pairingRate * 100).round()}%',
                        Icons.trending_up,
                        AppTheme.success,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.spacingL),

            // Achievements List
            Text(
              'Achievements',
              style: AppTheme.headingSmall,
            ),
            const SizedBox(height: AppTheme.spacingM),

            ..._buildAchievements(statistics),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCircle(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Icon(
            icon,
            size: 32,
            color: color,
          ),
        ),
        const SizedBox(height: AppTheme.spacingS),
        Text(
          value,
          style: AppTheme.headingSmall.copyWith(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: AppTheme.labelSmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  List<Widget> _buildAchievements(SockStatistics stats) {
    final achievements = <Achievement>[];

    // Collection achievements
    if (stats.totalSocks >= 1) {
      achievements.add(Achievement(
        title: 'First Steps',
        description: 'Added your first sock to the collection',
        emoji: '👶',
        color: AppTheme.primary,
        unlocked: true,
      ));
    }

    if (stats.totalSocks >= 5) {
      achievements.add(Achievement(
        title: 'Sock Collector',
        description: 'Added 5 socks to your collection',
        emoji: '🧦',
        color: AppTheme.primary,
        unlocked: true,
      ));
    }

    if (stats.totalSocks >= 10) {
      achievements.add(Achievement(
        title: 'Sock Enthusiast',
        description: 'Added 10 socks to your collection',
        emoji: '🎯',
        color: AppTheme.primary,
        unlocked: true,
      ));
    }

    if (stats.totalSocks >= 25) {
      achievements.add(Achievement(
        title: 'Sock Master',
        description: 'Added 25 socks to your collection',
        emoji: '👑',
        color: AppTheme.primary,
        unlocked: true,
      ));
    }

    // Reunion achievements
    if (stats.totalReunions >= 1) {
      achievements.add(Achievement(
        title: 'First Reunion',
        description: 'Reunited your first sock pair',
        emoji: '🎉',
        color: AppTheme.success,
        unlocked: true,
      ));
    }

    if (stats.totalReunions >= 5) {
      achievements.add(Achievement(
        title: 'Sock Hero',
        description: 'Reunited 5 sock pairs',
        emoji: '🦸',
        color: AppTheme.success,
        unlocked: true,
      ));
    }

    if (stats.totalReunions >= 10) {
      achievements.add(Achievement(
        title: 'Reunion Master',
        description: 'Reunited 10 sock pairs',
        emoji: '🏆',
        color: AppTheme.success,
        unlocked: true,
      ));
    }

    if (stats.totalReunions >= 25) {
      achievements.add(Achievement(
        title: 'Laundry Zen',
        description: 'Reunited 25 sock pairs',
        emoji: '🧘',
        color: AppTheme.success,
        unlocked: true,
      ));
    }

    if (stats.totalReunions >= 50) {
      achievements.add(Achievement(
        title: 'Sock Whisperer',
        description: 'Reunited 50 sock pairs',
        emoji: '👑',
        color: AppTheme.accent,
        unlocked: true,
      ));
    }

    // Perfect pairing achievement
    if (stats.totalSocks > 0 && stats.pairingRate >= 1.0) {
      achievements.add(Achievement(
        title: 'Perfect Pairing',
        description: 'All your socks are paired!',
        emoji: '✨',
        color: AppTheme.accent,
        unlocked: true,
      ));
    }

    // Add locked achievements for motivation
    if (stats.totalSocks < 5) {
      achievements.add(Achievement(
        title: 'Sock Collector',
        description: 'Add 5 socks to your collection',
        emoji: '🧦',
        color: AppTheme.textLight,
        unlocked: false,
        progress: stats.totalSocks / 5,
      ));
    }

    if (stats.totalReunions < 5) {
      achievements.add(Achievement(
        title: 'Sock Hero',
        description: 'Reunite 5 sock pairs',
        emoji: '🦸',
        color: AppTheme.textLight,
        unlocked: false,
        progress: stats.totalReunions / 5,
      ));
    }

    if (stats.totalSocks < 25) {
      achievements.add(Achievement(
        title: 'Sock Master',
        description: 'Add 25 socks to your collection',
        emoji: '👑',
        color: AppTheme.textLight,
        unlocked: false,
        progress: stats.totalSocks / 25,
      ));
    }

    return achievements.map((achievement) => _buildAchievementCard(achievement)).toList();
  }

  Widget _buildAchievementCard(Achievement achievement) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.spacingM),
      padding: const EdgeInsets.all(AppTheme.spacingL),
      decoration: BoxDecoration(
        color: achievement.unlocked ? AppTheme.surface : AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(AppTheme.radiusL),
        border: achievement.unlocked
            ? Border.all(color: achievement.color.withOpacity(0.3), width: 2)
            : null,
        boxShadow: achievement.unlocked
            ? [
                BoxShadow(
                  color: achievement.color.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          // Emoji/Icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: achievement.unlocked
                  ? achievement.color.withOpacity(0.1)
                  : AppTheme.textLight.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusL),
            ),
            child: Center(
              child: Text(
                achievement.emoji,
                style: TextStyle(
                  fontSize: 24,
                  color: achievement.unlocked ? achievement.color : AppTheme.textLight,
                ),
              ),
            ),
          ),

          const SizedBox(width: AppTheme.spacingM),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.title,
                  style: AppTheme.labelLarge.copyWith(
                    color: achievement.unlocked ? AppTheme.text : AppTheme.textLight,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppTheme.spacingXS),
                Text(
                  achievement.description,
                  style: AppTheme.bodySmall.copyWith(
                    color: achievement.unlocked ? AppTheme.textLight : AppTheme.textLight.withOpacity(0.7),
                  ),
                ),
                
                // Progress bar for locked achievements
                if (!achievement.unlocked && achievement.progress != null) ...[
                  const SizedBox(height: AppTheme.spacingS),
                  LinearProgressIndicator(
                    value: achievement.progress,
                    backgroundColor: AppTheme.surfaceVariant,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      achievement.color.withOpacity(0.3),
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacingXS),
                  Text(
                    '${(achievement.progress! * 100).round()}% complete',
                    style: AppTheme.labelSmall.copyWith(
                      color: AppTheme.textLight,
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Status icon
          Icon(
            achievement.unlocked ? Icons.check_circle : Icons.lock_outline,
            color: achievement.unlocked ? AppTheme.success : AppTheme.textLight,
            size: 24,
          ),
        ],
      ),
    );
  }
}

class Achievement {
  final String title;
  final String description;
  final String emoji;
  final Color color;
  final bool unlocked;
  final double? progress;

  Achievement({
    required this.title,
    required this.description,
    required this.emoji,
    required this.color,
    required this.unlocked,
    this.progress,
  });
}
