// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

/// Saved Places screen matching Screenshot 27.
class SavedPlacesView extends StatefulWidget {
  const SavedPlacesView({super.key, required this.repository});

  final TravelRepository repository;

  @override
  State<SavedPlacesView> createState() => _SavedPlacesViewState();
}

class _SavedPlacesViewState extends State<SavedPlacesView> {
  List<SavedPlace> _places = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await widget.repository.listSavedPlaces();
      if (mounted) {
        setState(() => _places = list);
      }
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _remove(SavedPlace place) async {
    if (place.id == null) return;
    await widget.repository.removeSavedPlace(place.id!);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _load,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BOOKMARKS',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Saved Places',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 20),
                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 64),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_error != null)
                  Text(_error!, style: const TextStyle(color: AppColors.danger))
                else if (_places.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(42),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.bookmark_border_rounded,
                          size: 40,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'No saved places yet',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Bookmark activities inside any itinerary to keep your favorite spots handy.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = constraints.maxWidth > 900
                          ? 3
                          : (constraints.maxWidth > 560 ? 2 : 1);
                      final width =
                          (constraints.maxWidth - (cols - 1) * 16) / cols;

                      return Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: _places
                            .map(
                              (place) => SizedBox(
                                width: width,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Stack(
                                        children: [
                                          DestinationCoverImage(
                                            imageUrl: place.imageUrl,
                                            height: 145,
                                            borderRadius: 15,
                                            label: place.destination,
                                          ),
                                          Positioned(
                                            top: 10,
                                            left: 10,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 9,
                                                    vertical: 4,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: Colors.white.withOpacity(
                                                  0.92,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                              child: Text(
                                                place.destination.toUpperCase(),
                                                style:
                                                    GoogleFonts.plusJakartaSans(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color:
                                                          AppColors.textPrimary,
                                                    ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: 6,
                                            right: 6,
                                            child: IconButton.filledTonal(
                                              onPressed: () => _remove(place),
                                              icon: const Icon(
                                                Icons.bookmark_remove_outlined,
                                                size: 18,
                                              ),
                                              style: IconButton.styleFrom(
                                                backgroundColor: Colors.white
                                                    .withOpacity(0.9),
                                                foregroundColor:
                                                    AppColors.danger,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(14),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              place.name,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.titleMedium,
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              place.description,
                                              maxLines: 3,
                                              overflow: TextOverflow.ellipsis,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodyMedium,
                                            ),
                                            const SizedBox(height: 12),
                                            Row(
                                              children: [
                                                Chip(
                                                  label: Text(place.category),
                                                  visualDensity:
                                                      VisualDensity.compact,
                                                  backgroundColor:
                                                      AppColors.surfaceMuted,
                                                  side: BorderSide.none,
                                                ),
                                                const Spacer(),
                                                TextButton(
                                                  onPressed: () => context.go(
                                                    '/app/create?destination=${Uri.encodeComponent(place.destination)}',
                                                  ),
                                                  child: const Text(
                                                    'Plan Trip',
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
