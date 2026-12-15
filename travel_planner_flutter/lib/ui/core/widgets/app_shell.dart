// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/repositories/travel_repository.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

/// Responsive authenticated workspace shell with sidebar on wide screens
/// and bottom navigation + drawer on compact screens.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
    required this.repository,
  });

  final StatefulNavigationShell navigationShell;
  final TravelRepository repository;

  static const double _wideBreakpoint = 880.0;

  static const List<({String label, IconData icon, String route})> _navItems = [
    (label: 'Overview', icon: Icons.dashboard_outlined, route: '/app/overview'),
    (
      label: 'Explore Vibes',
      icon: Icons.travel_explore_outlined,
      route: '/app/explore',
    ),
    (
      label: 'Plan New Trip',
      icon: Icons.add_circle_outline,
      route: '/app/create',
    ),
    (label: 'Saved Places', icon: Icons.bookmark_outline, route: '/app/saved'),
    (
      label: 'Trip Activity',
      icon: Icons.history_rounded,
      route: '/app/history',
    ),
    (label: 'Preferences', icon: Icons.tune_rounded, route: '/app/preferences'),
  ];

  void _onSelect(BuildContext context, int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  Future<void> _handleSignOut(BuildContext context) async {
    await repository.signOut();
    if (context.mounted) {
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= _wideBreakpoint;
        if (isWide) {
          return Scaffold(
            backgroundColor: AppColors.canvas,
            body: Row(
              children: [
                _Sidebar(
                  selectedIndex: navigationShell.currentIndex,
                  onSelect: (i) => _onSelect(context, i),
                  onSignOut: () => _handleSignOut(context),
                  onGoLanding: () => context.go('/'),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: navigationShell),
              ],
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.canvas,
          appBar: AppBar(
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            title: GestureDetector(
              onTap: () => context.go('/'),
              child: const BrandMark(),
            ),
            actions: [
              IconButton(
                tooltip: 'Preferences',
                onPressed: () => _onSelect(context, 5),
                icon: const Icon(Icons.tune_rounded),
              ),
              IconButton(
                tooltip: 'Sign out',
                onPressed: () => _handleSignOut(context),
                icon: const Icon(Icons.logout_rounded),
              ),
            ],
            bottom: const PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Divider(height: 1),
            ),
          ),
          body: navigationShell,
          bottomNavigationBar: NavigationBar(
            selectedIndex: navigationShell.currentIndex.clamp(0, 4),
            onDestinationSelected: (i) => _onSelect(context, i),
            backgroundColor: AppColors.surface,
            indicatorColor: AppColors.primaryLight,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.dashboard_outlined),
                label: 'Overview',
              ),
              NavigationDestination(
                icon: Icon(Icons.travel_explore_outlined),
                label: 'Explore',
              ),
              NavigationDestination(
                icon: Icon(Icons.add_circle_outline),
                label: 'Plan',
              ),
              NavigationDestination(
                icon: Icon(Icons.bookmark_outline),
                label: 'Saved',
              ),
              NavigationDestination(
                icon: Icon(Icons.history_rounded),
                label: 'History',
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.selectedIndex,
    required this.onSelect,
    required this.onSignOut,
    required this.onGoLanding,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onSignOut;
  final VoidCallback onGoLanding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 248,
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: InkWell(
              onTap: onGoLanding,
              borderRadius: BorderRadius.circular(10),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: BrandMark(),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'WORKSPACE',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              itemCount: AppShell._navItems.length,
              separatorBuilder: (_, _) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final item = AppShell._navItems[index];
                final selected = index == selectedIndex;
                return InkWell(
                  onTap: () => onSelect(index),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.primaryLight
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          item.icon,
                          size: 19,
                          color: selected
                              ? AppColors.primary
                              : AppColors.textSecondary,
                        ),
                        const SizedBox(width: 11),
                        Text(
                          item.label,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: selected
                                ? AppColors.primary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(),
          const SizedBox(height: 8),
          InkWell(
            onTap: onSignOut,
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  const Icon(
                    Icons.logout_rounded,
                    size: 18,
                    color: AppColors.textMuted,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Sign Out',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
