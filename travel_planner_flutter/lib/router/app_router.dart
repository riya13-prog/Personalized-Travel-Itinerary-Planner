// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/repositories/travel_repository.dart';
import '../ui/core/widgets/app_shell.dart';
import '../ui/features/auth/auth_view.dart';
import '../ui/features/create_trip/create_trip_view.dart';
import '../ui/features/explore/explore_view.dart';
import '../ui/features/history/history_view.dart';
import '../ui/features/landing/landing_view.dart';
import '../ui/features/overview/overview_view.dart';
import '../ui/features/preferences/preferences_view.dart';
import '../ui/features/saved_places/saved_places_view.dart';
import '../ui/features/shared_trip/shared_trip_view.dart';
import '../ui/features/trip_detail/trip_detail_view.dart';

/// Builds the declarative GoRouter with auth guards and nested workspace branches.
GoRouter buildAppRouter(TravelRepository repository) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: repository.authListenable,
    redirect: (context, state) {
      final path = state.uri.path;
      final isAuthed = repository.isAuthenticated;

      if (path.startsWith('/app') && !isAuthed) {
        return '/auth';
      }
      if (path == '/auth' && isAuthed) {
        return '/app/overview';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => LandingView(repository: repository),
      ),
      GoRoute(
        path: '/auth',
        builder: (context, state) => AuthView(repository: repository),
      ),
      GoRoute(
        path: '/explore',
        builder: (context, state) =>
            ExploreView(repository: repository, isPublicMode: true),
      ),
      GoRoute(
        path: '/shared/:token',
        builder: (context, state) => SharedTripView(
          repository: repository,
          shareToken: state.pathParameters['token']!,
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(
            navigationShell: navigationShell,
            repository: repository,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/overview',
                builder: (context, state) =>
                    OverviewView(repository: repository),
              ),
              GoRoute(
                path: '/app/trips/:id',
                builder: (context, state) {
                  final id =
                      int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
                  return TripDetailView(
                    repository: repository,
                    tripId: id,
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/explore',
                builder: (context, state) =>
                    ExploreView(repository: repository),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/create',
                builder: (context, state) {
                  final q = state.uri.queryParameters;
                  return CreateTripView(
                    repository: repository,
                    initialDestination: q['destination'],
                    initialStyle: q['style'],
                    initialBudget: double.tryParse(q['budget'] ?? ''),
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/saved',
                builder: (context, state) =>
                    SavedPlacesView(repository: repository),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/history',
                builder: (context, state) =>
                    HistoryView(repository: repository),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/preferences',
                builder: (context, state) =>
                    PreferencesView(repository: repository),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Page not found'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
