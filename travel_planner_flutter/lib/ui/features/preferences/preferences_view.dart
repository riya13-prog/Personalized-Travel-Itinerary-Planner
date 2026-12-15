// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import '../create_trip/create_trip_view_model.dart';

/// User Preferences & Planning Defaults view backed by PreferenceEndpoint.
class PreferencesView extends StatefulWidget {
  const PreferencesView({super.key, required this.repository});

  final TravelRepository repository;

  @override
  State<PreferencesView> createState() => _PreferencesViewState();
}

class _PreferencesViewState extends State<PreferencesView> {
  Preference? _pref;
  bool _loading = true;
  bool _saving = false;
  String? _error;

  final Set<String> _styles = {};
  final Set<String> _interests = {};
  final Set<String> _dietary = {};
  String _pace = 'moderate';
  double _budget = 3500;
  final TextEditingController _mobilityCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _mobilityCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final p = await widget.repository.getPreferences();
      if (mounted) {
        setState(() {
          _pref = p;
          _styles
            ..clear()
            ..addAll(p.preferredStyles);
          _interests
            ..clear()
            ..addAll(p.favoriteInterests);
          _dietary
            ..clear()
            ..addAll(p.dietaryRestrictions);
          _pace = p.defaultPace;
          _budget = p.defaultBudgetPerDayInr;
          _mobilityCtrl.text = p.mobilityConcerns ?? '';
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    final current = _pref;
    if (current == null) return;
    setState(() => _saving = true);
    try {
      final updated = await widget.repository.savePreferences(
        current.copyWith(
          preferredStyles: _styles.toList(),
          favoriteInterests: _interests.toList(),
          defaultPace: _pace,
          defaultBudgetPerDayInr: _budget,
          dietaryRestrictions: _dietary.toList(),
          mobilityConcerns: _mobilityCtrl.text.trim().isEmpty
              ? null
              : _mobilityCtrl.text.trim(),
        ),
      );
      if (mounted) {
        setState(() => _pref = updated);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Travel preferences saved')),
        );
      }
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'DEFAULTS',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.9,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Travel Preferences',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              if (_loading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 64),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_error != null) ...[
                        Text(
                          _error!,
                          style: const TextStyle(color: AppColors.danger),
                        ),
                        const SizedBox(height: 12),
                      ],
                      Text(
                        'PREFERRED STYLES',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: CreateTripViewModel.travelStyles.map((s) {
                          return FilterChip(
                            label: Text(s),
                            selected: _styles.contains(s),
                            onSelected: (v) => setState(
                              () => v ? _styles.add(s) : _styles.remove(s),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'FAVORITE INTERESTS',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: CreateTripViewModel.interestOptions.map((i) {
                          return FilterChip(
                            label: Text(i),
                            selected: _interests.contains(i),
                            onSelected: (v) => setState(
                              () =>
                                  v ? _interests.add(i) : _interests.remove(i),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'DEFAULT PACE',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(
                            value: 'relaxed',
                            label: Text('Relaxed'),
                          ),
                          ButtonSegment(
                            value: 'moderate',
                            label: Text('Moderate'),
                          ),
                          ButtonSegment(value: 'fast', label: Text('Fast')),
                        ],
                        selected: {_pace},
                        onSelectionChanged: (v) =>
                            setState(() => _pace = v.first),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'DEFAULT DAILY BUDGET: ${formatInr(_budget)}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Slider(
                        value: _budget.clamp(1000, 25000),
                        min: 1000,
                        max: 25000,
                        divisions: 48,
                        onChanged: (v) => setState(() => _budget = v),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'DIETARY RESTRICTIONS',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: CreateTripViewModel.dietaryOptions.map((d) {
                          return FilterChip(
                            label: Text(d),
                            selected: _dietary.contains(d),
                            onSelected: (v) => setState(
                              () => v ? _dietary.add(d) : _dietary.remove(d),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _mobilityCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Default Mobility Notes',
                        ),
                      ),
                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton.icon(
                          onPressed: _saving ? null : _save,
                          icon: const Icon(Icons.save_outlined, size: 18),
                          label: Text(
                            _saving ? 'Saving...' : 'Save Preferences',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
