// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import 'trip_detail_view_model.dart';

/// Day-wise Trip & Itinerary view matching Screenshots 25 & 16.
class TripDetailView extends StatefulWidget {
  const TripDetailView({
    super.key,
    required this.repository,
    required this.tripId,
  });

  final TravelRepository repository;
  final int tripId;

  @override
  State<TripDetailView> createState() => _TripDetailViewState();
}

class _TripDetailViewState extends State<TripDetailView> {
  late final TripDetailViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = TripDetailViewModel(
      repository: widget.repository,
      tripId: widget.tripId,
    )..load();
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _vm,
      builder: (context, _) {
        if (_vm.isLoading && _vm.detail == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (_vm.error != null && _vm.detail == null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _vm.error!,
                  style: const TextStyle(color: AppColors.danger),
                ),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: _vm.load, child: const Text('Retry')),
              ],
            ),
          );
        }

        final detail = _vm.detail;
        if (detail == null) {
          return const Center(child: Text('Trip not found.'));
        }

        final trip = detail.trip;
        final itinerary = detail.itinerary;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1140),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ObsidianTripHeader(
                    trip: trip,
                    providerUsed: itinerary?.aiProviderUsed,
                    isBusy: _vm.isBusy,
                    onRegenerateAll: _vm.regenerateFullItinerary,
                    onShare: () => _showShareDialog(context),
                    onExport: () => _showExportDialog(context),
                  ),
                  if (_vm.isBusy) ...[
                    const SizedBox(height: 12),
                    const LinearProgressIndicator(),
                  ],
                  if (_vm.error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _vm.error!,
                      style: const TextStyle(color: AppColors.danger),
                    ),
                  ],
                  const SizedBox(height: 24),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 900;
                      final sidebar = _TripSummarySidebar(
                        trip: trip,
                        summary: itinerary?.summary,
                      );
                      final dayList = itinerary == null
                          ? const Card(
                              child: Padding(
                                padding: EdgeInsets.all(24),
                                child: Text('No itinerary generated yet.'),
                              ),
                            )
                          : Column(
                              children: itinerary.days
                                  .map(
                                    (day) => Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 20,
                                      ),
                                      child: _DayOverviewCard(
                                        day: day,
                                        onRegenerateDay: () =>
                                            _showRegenerateDayDialog(
                                              context,
                                              day,
                                            ),
                                        onSaveActivity: (act) =>
                                            _savePlace(context, act),
                                        onEditActivity: (idx, act) =>
                                            _showEditActivityDialog(
                                              context,
                                              day.dayNumber,
                                              idx,
                                              act,
                                            ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            );

                      if (isWide) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(width: 280, child: sidebar),
                            const SizedBox(width: 24),
                            Expanded(child: dayList),
                          ],
                        );
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          sidebar,
                          const SizedBox(height: 20),
                          dayList,
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _savePlace(
    BuildContext context,
    ItineraryActivity act,
  ) async {
    final ok = await _vm.savePlaceFromActivity(act);
    if (context.mounted && ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saved "${act.title}" to Saved Places')),
      );
    }
  }

  Future<void> _showRegenerateDayDialog(
    BuildContext context,
    ItineraryDay day,
  ) async {
    final feedbackCtrl = TextEditingController();
    String? selectedPace;

    final submitted = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text('Refine Day ${day.dayNumber}: ${day.title}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: feedbackCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Vibe or adjustment prompt',
                  hintText:
                      'e.g., More street food and sunset viewpoints, less walking',
                ),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: selectedPace,
                decoration: const InputDecoration(
                  labelText: 'Pace override (optional)',
                ),
                items: const [
                  DropdownMenuItem(value: 'relaxed', child: Text('Relaxed')),
                  DropdownMenuItem(value: 'moderate', child: Text('Moderate')),
                  DropdownMenuItem(value: 'fast', child: Text('Fast')),
                ],
                onChanged: (v) => setState(() => selectedPace = v),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(ctx, true),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Regenerate Day'),
            ),
          ],
        ),
      ),
    );

    if (submitted == true) {
      await _vm.regenerateDay(
        dayNumber: day.dayNumber,
        vibeFeedback: feedbackCtrl.text,
        newPace: selectedPace,
      );
    }
    feedbackCtrl.dispose();
  }

  Future<void> _showEditActivityDialog(
    BuildContext context,
    int dayNumber,
    int index,
    ItineraryActivity activity,
  ) async {
    final titleCtrl = TextEditingController(text: activity.title);
    final descCtrl = TextEditingController(text: activity.description);
    final costCtrl = TextEditingController(
      text: activity.estimatedCostInr.round().toString(),
    );
    final durationCtrl = TextEditingController(
      text: activity.durationMinutes.toString(),
    );

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Activity'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: durationCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Minutes'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: costCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Cost (INR)',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save Changes'),
          ),
        ],
      ),
    );

    if (saved == true) {
      final cost =
          double.tryParse(costCtrl.text.trim()) ?? activity.estimatedCostInr;
      final mins =
          int.tryParse(durationCtrl.text.trim()) ?? activity.durationMinutes;
      await _vm.updateActivity(
        dayNumber: dayNumber,
        activityIndex: index,
        updatedActivity: activity.copyWith(
          title: titleCtrl.text.trim().isEmpty
              ? activity.title
              : titleCtrl.text.trim(),
          description: descCtrl.text.trim().isEmpty
              ? activity.description
              : descCtrl.text.trim(),
          durationMinutes: mins,
          estimatedCostInr: cost,
          costDisplay: cost == 0 ? 'Free' : '₹${cost.round()}',
        ),
      );
    }

    titleCtrl.dispose();
    descCtrl.dispose();
    costCtrl.dispose();
    durationCtrl.dispose();
  }

  Future<void> _showShareDialog(BuildContext context) async {
    final token = await _vm.createShareToken();
    if (token == null || !context.mounted) return;
    final sharePath = '${Uri.base.origin}/shared/$token';

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Share Itinerary'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Anyone with this link can view your itinerary:'),
            const SizedBox(height: 12),
            SelectableText(
              sharePath,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 13,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final ok = await _vm.revokeShareLink();
              if (ctx.mounted && ok) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Share link revoked')),
                );
              }
            },
            child: const Text(
              'Revoke Link',
              style: TextStyle(color: AppColors.danger),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: sharePath));
              if (ctx.mounted) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Share link copied to clipboard'),
                  ),
                );
              }
            },
            icon: const Icon(Icons.copy_rounded, size: 16),
            label: const Text('Copy Link'),
          ),
        ],
      ),
    );
  }

  Future<void> _showExportDialog(BuildContext context) async {
    final markdown = await _vm.exportMarkdown();
    if (markdown == null || !context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Export Itinerary (Markdown)'),
        content: SizedBox(
          width: 560,
          height: 360,
          child: SingleChildScrollView(
            child: SelectableText(
              markdown,
              style: GoogleFonts.jetBrainsMono(fontSize: 12),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: markdown));
              if (ctx.mounted) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Markdown itinerary copied to clipboard'),
                  ),
                );
              }
            },
            icon: const Icon(Icons.download_rounded, size: 16),
            label: const Text('Copy Markdown'),
          ),
        ],
      ),
    );
  }
}

class _ObsidianTripHeader extends StatelessWidget {
  const _ObsidianTripHeader({
    required this.trip,
    required this.providerUsed,
    required this.isBusy,
    required this.onRegenerateAll,
    required this.onShare,
    required this.onExport,
  });

  final Trip trip;
  final String? providerUsed;
  final bool isBusy;
  final VoidCallback onRegenerateAll;
  final VoidCallback onShare;
  final VoidCallback onExport;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.obsidian, AppColors.obsidianSoft],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 16,
        spacing: 16,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'LIVE ITINERARY',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                        color: const Color(0xFF93C5FD),
                      ),
                    ),
                  ),
                  if (providerUsed != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'AI: $providerUsed',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 10,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 10),
              Text(
                trip.destination,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              OutlinedButton.icon(
                onPressed: isBusy ? null : onShare,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white24),
                ),
                icon: const Icon(Icons.share_outlined, size: 17),
                label: const Text('Share'),
              ),
              OutlinedButton.icon(
                onPressed: isBusy ? null : onExport,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white24),
                ),
                icon: const Icon(Icons.download_outlined, size: 17),
                label: const Text('Export'),
              ),
              ElevatedButton.icon(
                onPressed: isBusy ? null : onRegenerateAll,
                icon: const Icon(Icons.auto_awesome_rounded, size: 17),
                label: const Text('Regenerate All'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TripSummarySidebar extends StatelessWidget {
  const _TripSummarySidebar({
    required this.trip,
    required this.summary,
  });

  final Trip trip;
  final String? summary;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sidebarItem(
                Icons.calendar_today_outlined,
                'DURATION',
                '${formatShortDate(trip.startDate)} – ${formatShortDate(trip.endDate)} (${trip.durationDays}d)',
              ),
              const SizedBox(height: 14),
              _sidebarItem(
                Icons.group_outlined,
                'GROUP SIZE',
                '${trip.groupSize} Traveler${trip.groupSize > 1 ? 's' : ''}',
              ),
              const SizedBox(height: 14),
              _sidebarItem(
                Icons.bolt_outlined,
                'STYLE & PACE',
                '${trip.travelStyle} · ${trip.pace}',
              ),
              if (trip.interests.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'CORE INTERESTS',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.7,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: trip.interests
                      .map(
                        (i) => Chip(
                          label: Text(i),
                          visualDensity: VisualDensity.compact,
                          backgroundColor: AppColors.surfaceMuted,
                          side: BorderSide.none,
                        ),
                      )
                      .toList(),
                ),
              ],
              if (summary != null && summary!.isNotEmpty) ...[
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 10),
                Text(
                  summary!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1D4ED8), Color(0xFF0284C7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TOTAL ESTIMATED COST',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                formatInr(trip.totalEstimatedCost),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Cap: ${formatInr(trip.budgetPerDayInr)} / day',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sidebarItem(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 17, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.7,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DayOverviewCard extends StatelessWidget {
  const _DayOverviewCard({
    required this.day,
    required this.onRegenerateDay,
    required this.onSaveActivity,
    required this.onEditActivity,
  });

  final ItineraryDay day;
  final VoidCallback onRegenerateDay;
  final ValueChanged<ItineraryActivity> onSaveActivity;
  final void Function(int index, ItineraryActivity activity) onEditActivity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    day.dayNumber.toString().padLeft(2, '0'),
                    style: GoogleFonts.jetBrainsMono(
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      day.dateLabel,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                    Text(
                      'Day ${day.dayNumber} Overview · ${day.title}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'DAILY CAP',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Text(
                    '${formatInr(day.estimatedCostInr)} / ${formatInr(day.dailyCapInr)}',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.emerald,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: 'Refine / Regenerate Day',
                onPressed: onRegenerateDay,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final twoCols = constraints.maxWidth > 540;
              final width = twoCols
                  ? (constraints.maxWidth - 14) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: List.generate(day.activities.length, (index) {
                  final act = day.activities[index];
                  final meta = slotMeta(act.slot);
                  return SizedBox(
                    width: width,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.canvas,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(meta.icon, size: 15, color: meta.color),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  meta.label,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.7,
                                    color: meta.color,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Save Place',
                                onPressed: () => onSaveActivity(act),
                                icon: const Icon(
                                  Icons.bookmark_add_outlined,
                                  size: 17,
                                ),
                                visualDensity: VisualDensity.compact,
                              ),
                              IconButton(
                                tooltip: 'Edit Activity',
                                onPressed: () => onEditActivity(index, act),
                                icon: const Icon(Icons.edit_outlined, size: 17),
                                visualDensity: VisualDensity.compact,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            act.title,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            act.description,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${act.locationName} · ${act.durationMinutes} min · ${act.costDisplay}',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 11,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              );
            },
          ),
          if (day.notes != null && day.notes!.trim().isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Tip: ${day.notes}',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
