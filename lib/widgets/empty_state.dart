import 'package:flutter/material.dart';
import '../providers/sock_provider.dart';
import '../theme/app_theme.dart';

class EmptyState extends StatelessWidget {
  final SockFilter filter;
  final VoidCallback onAddSock;

  const EmptyState({
    super.key,
    required this.filter,
    required this.onAddSock,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Large emoji
            Text(
              _getEmoji(),
              style: const TextStyle(fontSize: 80),
            ),
            
            const SizedBox(height: AppTheme.spacingL),
            
            // Title
            Text(
              _getTitle(),
              style: AppTheme.headingMedium,
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: AppTheme.spacingM),
            
            // Description
            Text(
              _getDescription(),
              style: AppTheme.bodyLarge.copyWith(
                color: AppTheme.textLight,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: AppTheme.spacingXL),
            
            // Add Sock Button
            ElevatedButton.icon(
              onPressed: onAddSock,
              icon: const Icon(Icons.add),
              label: const Text('Add Your First Sock'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingL,
                  vertical: AppTheme.spacingM,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusM),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getEmoji() {
    switch (filter) {
      case SockFilter.all:
        return '🧦';
      case SockFilter.missing:
        return '🔍';
      case SockFilter.paired:
        return '🎉';
    }
  }

  String _getTitle() {
    switch (filter) {
      case SockFilter.all:
        return 'No Socks Yet!';
      case SockFilter.missing:
        return 'No Missing Socks!';
      case SockFilter.paired:
        return 'No Paired Socks Yet';
    }
  }

  String _getDescription() {
    switch (filter) {
      case SockFilter.all:
        return 'Start your sock collection by adding your first pair. Take a photo, give it a name, and never lose track again!';
      case SockFilter.missing:
        return 'Great news! All your socks are currently paired. Time to do some laundry and add more socks to your collection!';
      case SockFilter.paired:
        return 'You haven\'t reunited any sock pairs yet. Mark your socks as found when you find their missing halves!';
    }
  }
}
