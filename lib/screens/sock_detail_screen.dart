import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:io';
import '../models/sock_model.dart';
import '../providers/sock_provider.dart';
import '../theme/app_theme.dart';

class SockDetailScreen extends ConsumerStatefulWidget {
  final Sock sock;

  const SockDetailScreen({
    super.key,
    required this.sock,
  });

  @override
  ConsumerState<SockDetailScreen> createState() => _SockDetailScreenState();
}

class _SockDetailScreenState extends ConsumerState<SockDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppTheme.mediumAnimation,
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _bounceAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _togglePaired() {
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
    ref.read(socksProvider.notifier).toggleSockPaired(widget.sock.id);
  }

  void _deleteSock() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Sock'),
        content: Text('Are you sure you want to delete ${widget.sock.displayName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(socksProvider.notifier).deleteSock(widget.sock.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${widget.sock.displayName} deleted'),
                  backgroundColor: AppTheme.error,
                ),
              );
            },
            style: TextButton.styleFrom(foregroundColor: AppTheme.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sock = ref.watch(socksProvider).firstWhere(
      (s) => s.id == widget.sock.id,
      orElse: () => widget.sock,
    );

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(sock.displayName),
        backgroundColor: AppTheme.background,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _deleteSock,
            icon: const Icon(Icons.delete_outline),
            color: AppTheme.error,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Center(
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(AppTheme.radiusXL),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.text.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: sock.imagePath != null && File(sock.imagePath!).existsSync()
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(AppTheme.radiusXL),
                        child: Image.file(
                          File(sock.imagePath!),
                          fit: BoxFit.cover,
                        ),
                      )
                    : _buildPlaceholderImage(sock),
              ),
            ),

            const SizedBox(height: AppTheme.spacingXL),

            // Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.spacingL),
              decoration: AppTheme.cardDecoration,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Status',
                            style: AppTheme.labelMedium.copyWith(
                              color: AppTheme.textLight,
                            ),
                          ),
                          const SizedBox(height: AppTheme.spacingXS),
                          Text(
                            sock.statusText,
                            style: AppTheme.headingSmall.copyWith(
                              color: sock.isPaired ? AppTheme.success : AppTheme.warning,
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: _togglePaired,
                        child: AnimatedBuilder(
                          animation: _bounceAnimation,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: 1.0 + (_bounceAnimation.value * 0.1),
                              child: Container(
                                padding: const EdgeInsets.all(AppTheme.spacingM),
                                decoration: BoxDecoration(
                                  color: sock.isPaired
                                      ? AppTheme.success.withOpacity(0.1)
                                      : AppTheme.warning.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(AppTheme.radiusL),
                                  border: Border.all(
                                    color: sock.isPaired ? AppTheme.success : AppTheme.warning,
                                    width: 2,
                                  ),
                                ),
                                child: Text(
                                  sock.statusEmoji,
                                  style: const TextStyle(fontSize: 32),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppTheme.spacingM),
                  
                  // Toggle Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _togglePaired,
                      icon: Icon(
                        sock.isPaired ? Icons.help_outline : Icons.check_circle,
                      ),
                      label: Text(
                        sock.isPaired ? 'Mark as Missing' : 'Mark as Found',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: sock.isPaired ? AppTheme.warning : AppTheme.success,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingM),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppTheme.radiusM),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.spacingL),

            // Details Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.spacingL),
              decoration: AppTheme.cardDecoration,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Details',
                    style: AppTheme.headingSmall,
                  ),
                  
                  const SizedBox(height: AppTheme.spacingM),
                  
                  _buildDetailRow(
                    'Name',
                    sock.name,
                    Icons.checkroom,
                  ),
                  
                  if (sock.emoji != null) ...[
                    const SizedBox(height: AppTheme.spacingS),
                    _buildDetailRow(
                      'Emoji',
                      sock.emoji!,
                      Icons.emoji_emotions,
                    ),
                  ],
                  
                  const SizedBox(height: AppTheme.spacingS),
                  _buildDetailRow(
                    'Date Added',
                    _formatDate(sock.dateAdded),
                    Icons.calendar_today,
                  ),
                  
                  const SizedBox(height: AppTheme.spacingS),
                  _buildDetailRow(
                    'Days in Collection',
                    '${sock.daysSinceAdded} days',
                    Icons.schedule,
                  ),
                  
                  if (sock.reunionCount > 0) ...[
                    const SizedBox(height: AppTheme.spacingS),
                    _buildDetailRow(
                      'Reunion Count',
                      '${sock.reunionCount} times',
                      Icons.celebration,
                      color: AppTheme.accent,
                    ),
                  ],
                  
                  if (sock.notes != null && sock.notes!.isNotEmpty) ...[
                    const SizedBox(height: AppTheme.spacingM),
                    Text(
                      'Notes',
                      style: AppTheme.labelMedium.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingS),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppTheme.spacingM),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(AppTheme.radiusS),
                      ),
                      child: Text(
                        sock.notes!,
                        style: AppTheme.bodyMedium,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon, {Color? color}) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: color ?? AppTheme.primary,
        ),
        const SizedBox(width: AppTheme.spacingS),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTheme.labelSmall.copyWith(
                  color: AppTheme.textLight,
                ),
              ),
              Text(
                value,
                style: AppTheme.bodyMedium.copyWith(
                  color: color ?? AppTheme.text,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceholderImage(Sock sock) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primary.withOpacity(0.3),
            AppTheme.secondary.withOpacity(0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusXL),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.checkroom,
              size: 64,
              color: AppTheme.primary.withOpacity(0.7),
            ),
            const SizedBox(height: AppTheme.spacingM),
            Text(
              sock.emoji ?? '🧦',
              style: const TextStyle(fontSize: 48),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;
    
    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference < 7) {
      return '$difference days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
