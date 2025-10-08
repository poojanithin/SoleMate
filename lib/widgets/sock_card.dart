import 'package:flutter/material.dart';
import '../models/sock_model.dart';
import '../theme/app_theme.dart';

class SockCard extends StatefulWidget {
  final Sock sock;
  final VoidCallback onTap;
  final VoidCallback onTogglePaired;

  const SockCard({
    super.key,
    required this.sock,
    required this.onTap,
    required this.onTogglePaired,
  });

  @override
  State<SockCard> createState() => _SockCardState();
}

class _SockCardState extends State<SockCard>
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

  void _handleTap() {
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
    widget.onTap();
  }

  void _handleTogglePaired() {
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
    widget.onTogglePaired();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: GestureDetector(
            onTap: _handleTap,
            child: Container(
              decoration: AppTheme.cardDecoration,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image Section
                  Expanded(
                    flex: 3,
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(AppTheme.radiusL),
                          topRight: Radius.circular(AppTheme.radiusL),
                        ),
                        color: AppTheme.surfaceVariant,
                      ),
                      child: widget.sock.imagePath != null
                          ? ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(AppTheme.radiusL),
                                topRight: Radius.circular(AppTheme.radiusL),
                              ),
                              child: Image.asset(
                                widget.sock.imagePath!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return _buildPlaceholderImage();
                                },
                              ),
                            )
                          : _buildPlaceholderImage(),
                    ),
                  ),
                  
                  // Content Section
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.spacingS),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name and Status
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  widget.sock.displayName,
                                  style: AppTheme.labelLarge,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              GestureDetector(
                                onTap: _handleTogglePaired,
                                child: AnimatedBuilder(
                                  animation: _bounceAnimation,
                                  builder: (context, child) {
                                    return Transform.scale(
                                      scale: 1.0 + (_bounceAnimation.value * 0.1),
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: widget.sock.isPaired
                                              ? AppTheme.success.withOpacity(0.1)
                                              : AppTheme.warning.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          widget.sock.statusEmoji,
                                          style: const TextStyle(fontSize: 16),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: AppTheme.spacingXS),
                          
                          // Status Text
                          Text(
                            widget.sock.statusText,
                            style: AppTheme.bodySmall.copyWith(
                              color: widget.sock.isPaired
                                  ? AppTheme.success
                                  : AppTheme.warning,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          
                          const Spacer(),
                          
                          // Days since added
                          Text(
                            'Added ${widget.sock.daysSinceAdded} days ago',
                            style: AppTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPlaceholderImage() {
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
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.checkroom,
              size: 48,
              color: AppTheme.primary.withOpacity(0.7),
            ),
            const SizedBox(height: AppTheme.spacingS),
            Text(
              widget.sock.emoji ?? '🧦',
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
