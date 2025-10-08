import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/app_theme.dart';
import '../providers/sock_provider.dart';
import '../widgets/sock_card.dart';
import '../widgets/filter_bar.dart';
import '../widgets/empty_state.dart';
import 'add_sock_screen.dart';
import 'sock_detail_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final socks = ref.watch(socksProvider);
    final filter = ref.watch(filterProvider);
    final statistics = ref.watch(statisticsProvider);
    
    final filteredSocks = ref.read(socksProvider.notifier).getFilteredSocks(filter);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Column(
          children: [
            Text(
              'SoleMate 🧦',
              style: AppTheme.headingMedium,
            ),
            Text(
              statistics.statusText,
              style: AppTheme.bodySmall,
            ),
          ],
        ),
        backgroundColor: AppTheme.background,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Statistics Card
          if (socks.isNotEmpty)
            Container(
              margin: const EdgeInsets.all(AppTheme.spacingM),
              padding: const EdgeInsets.all(AppTheme.spacingM),
              decoration: AppTheme.cardDecoration,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem(
                    'Total',
                    statistics.totalSocks.toString(),
                    Icons.checkroom,
                  ),
                  _buildStatItem(
                    'Paired',
                    statistics.pairedSocks.toString(),
                    Icons.check_circle,
                    color: AppTheme.success,
                  ),
                  _buildStatItem(
                    'Missing',
                    statistics.missingSocks.toString(),
                    Icons.help_outline,
                    color: AppTheme.warning,
                  ),
                  _buildStatItem(
                    'Reunions',
                    statistics.totalReunions.toString(),
                    Icons.celebration,
                    color: AppTheme.accent,
                  ),
                ],
              ),
            ),

          // Filter Bar
          FilterBar(
            currentFilter: filter,
            onFilterChanged: (newFilter) {
              ref.read(filterProvider.notifier).state = newFilter;
            },
          ),

          // Socks Grid
          Expanded(
            child: filteredSocks.isEmpty
                ? EmptyState(
                    filter: filter,
                    onAddSock: () => _navigateToAddSock(context),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacingM,
                    ),
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.8,
                        crossAxisSpacing: AppTheme.spacingM,
                        mainAxisSpacing: AppTheme.spacingM,
                      ),
                      itemCount: filteredSocks.length,
                      itemBuilder: (context, index) {
                        final sock = filteredSocks[index];
                        return SockCard(
                          sock: sock,
                          onTap: () => _navigateToDetail(context, sock),
                          onTogglePaired: () {
                            ref.read(socksProvider.notifier).toggleSockPaired(sock.id);
                          },
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToAddSock(context),
        backgroundColor: AppTheme.accent,
        foregroundColor: AppTheme.text,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, {Color? color}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: color ?? AppTheme.primary,
          size: 24,
        ),
        const SizedBox(height: AppTheme.spacingXS),
        Text(
          value,
          style: AppTheme.headingSmall.copyWith(
            color: color ?? AppTheme.primary,
          ),
        ),
        Text(
          label,
          style: AppTheme.labelSmall,
        ),
      ],
    );
  }

  void _navigateToAddSock(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const AddSockScreen(),
      ),
    );
  }

  void _navigateToDetail(BuildContext context, sock) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SockDetailScreen(sock: sock),
      ),
    );
  }
}
