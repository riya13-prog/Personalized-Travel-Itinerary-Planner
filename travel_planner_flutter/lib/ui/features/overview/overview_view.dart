// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import 'overview_view_model.dart';

/// Workspace Overview screen displaying KPIs and the traveler's itineraries.
class OverviewView extends StatefulWidget {
  const OverviewView({super.key, required this.repository});

  final TravelRepository repository;

  @override
  State<OverviewView> createState() => _OverviewViewState();
}

class _OverviewViewState extends State<OverviewView> {
  late final OverviewViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = OverviewViewModel(repository: widget.repository)..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final summary = _viewModel.summary;

        return RefreshIndicator(
          onRefresh: _viewModel.load,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'WORKSPACE',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.9,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Overview',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium,
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => context.go('/app/create'),
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text('Plan New Trip'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    if (_viewModel.isLoading && summary == null)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 64),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (_viewModel.error != null && summary == null)
                      _ErrorCard(
                        message: _viewModel.error!,
                        onRetry: _viewModel.load,
                      )
                    else if (summary != null) ...[
                      _KpiGrid(summary: summary),
                      const SizedBox(height: 28),
                      Row(
                        children: [
                          Text(
                            'Your Itineraries',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const Spacer(),
                          TextButton.icon(
                            onPressed: () => context.go('/app/explore'),
                            icon: const Icon(Icons.explore_outlined, size: 18),
                            label: const Text('Browse Vibes'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      if (summary.recentTrips.isEmpty)
                        _EmptyTripsCard(
                          onCreate: () => context.go('/app/create'),
                          onExplore: () => context.go('/app/explore'),
                        )
                      else
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final cols = constraints.maxWidth > 900
                                ? 3
                                : (constraints.maxWidth > 580 ? 2 : 1);
                            final width =
                                (constraints.maxWidth - (cols - 1) * 16) / cols;
                            return Wrap(
                              spacing: 16,
                              runSpacing: 16,
                              children: summary.recentTrips
                                  .map(
                                    (trip) => SizedBox(
                                      width: width,
                                      child: _TripCard(
                                        trip: trip,
                                        onOpen: () =>
                                            context.go('/app/trips/${trip.id}'),
                                        onDelete: () => _confirmDelete(trip),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            );
                          },
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _confirmDelete(Trip trip) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete ${trip.destination}?'),
        content: const Text(
          'This removes the trip and its generated itinerary permanently.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && trip.id != null) {
      await _viewModel.deleteTrip(trip.id!);
    }
  }
}

class _KpiGrid extends StatelessWidget {
  const _KpiGrid({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth > 860
            ? 3
            : (constraints.maxWidth > 540 ? 2 : 1);
        final width = (constraints.maxWidth - (cols - 1) * 14) / cols;

        return Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            SizedBox(
              width: width,
              child: KpiStatCard(
                label: 'Total Trips',
                value: '${summary.totalTrips}',
                icon: Icons.luggage_outlined,
                accentColor: AppColors.primary,
              ),
            ),
            SizedBox(
              width: width,
              child: KpiStatCard(
                label: 'Generated Itineraries',
                value: '${summary.generatedItineraries}',
                icon: Icons.auto_awesome_outlined,
                accentColor: AppColors.accent,
              ),
            ),
            SizedBox(
              width: width,
              child: KpiStatCard(
                label: 'Saved Places',
                value: '${summary.savedPlacesCount}',
                icon: Icons.bookmark_border_rounded,
                accentColor: AppColors.emerald,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TripCard extends StatelessWidget {
  const _TripCard({
    required this.trip,
    required this.onOpen,
    required this.onDelete,
  });

  final Trip trip;
  final VoidCallback onOpen;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onOpen,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                DestinationCoverImage(
                  imageUrl: trip.imageUrl,
                  height: 150,
                  borderRadius: 15,
                  label: trip.destination,
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.obsidian.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${trip.durationDays} DAYS · ${trip.travelStyle.toUpperCase()}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: IconButton.filledTonal(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.9),
                      foregroundColor: AppColors.danger,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    trip.destination,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${formatShortDate(trip.startDate)} – ${formatShortDate(trip.endDate)}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.emeraldLight,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'Est. ${formatInr(trip.totalEstimatedCost)}',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.emerald,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${trip.groupSize} traveler${trip.groupSize > 1 ? 's' : ''}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyTripsCard extends StatelessWidget {
  const _EmptyTripsCard({
    required this.onCreate,
    required this.onExplore,
  });

  final VoidCallback onCreate;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.flight_takeoff_rounded,
            size: 44,
            color: AppColors.primary,
          ),
          const SizedBox(height: 14),
          Text(
            'No trips planned yet',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            'Create your first AI-personalized itinerary or browse trending destination vibes.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ElevatedButton.icon(
                onPressed: onCreate,
                icon: const Icon(Icons.auto_awesome_rounded, size: 18),
                label: const Text('Create First Trip'),
              ),
              OutlinedButton.icon(
                onPressed: onExplore,
                icon: const Icon(Icons.explore_outlined, size: 18),
                label: const Text('Explore Destinations'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.dangerLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.danger.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded, color: AppColors.danger),
          const SizedBox(width: 12),
          Expanded(child: Text(message)),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
