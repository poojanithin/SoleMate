import 'package:flutter/material.dart';
import '../providers/sock_provider.dart';
import '../theme/app_theme.dart';

class FilterBar extends StatelessWidget {
  final SockFilter currentFilter;
  final Function(SockFilter) onFilterChanged;

  const FilterBar({
    super.key,
    required this.currentFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingM),
      padding: const EdgeInsets.all(AppTheme.spacingS),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusM),
        boxShadow: [
          BoxShadow(
            color: AppTheme.text.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildFilterChip(
            label: 'All',
            filter: SockFilter.all,
            icon: Icons.checkroom,
          ),
          const SizedBox(width: AppTheme.spacingS),
          _buildFilterChip(
            label: 'Missing',
            filter: SockFilter.missing,
            icon: Icons.help_outline,
            color: AppTheme.warning,
          ),
          const SizedBox(width: AppTheme.spacingS),
          _buildFilterChip(
            label: 'Paired',
            filter: SockFilter.paired,
            icon: Icons.check_circle,
            color: AppTheme.success,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required SockFilter filter,
    required IconData icon,
    Color? color,
  }) {
    final isSelected = currentFilter == filter;
    final chipColor = color ?? AppTheme.primary;

    return Expanded(
      child: GestureDetector(
        onTap: () => onFilterChanged(filter),
        child: AnimatedContainer(
          duration: AppTheme.shortAnimation,
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.spacingS,
            vertical: AppTheme.spacingS,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? chipColor.withOpacity(0.2)
                : AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(AppTheme.radiusS),
            border: isSelected
                ? Border.all(color: chipColor, width: 1.5)
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: isSelected ? chipColor : AppTheme.textLight,
              ),
              const SizedBox(width: AppTheme.spacingXS),
              Text(
                label,
                style: AppTheme.labelMedium.copyWith(
                  color: isSelected ? chipColor : AppTheme.textLight,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
