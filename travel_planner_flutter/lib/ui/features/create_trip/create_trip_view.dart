// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';
import 'create_trip_view_model.dart';

/// 3-step Create Trip wizard matching Screenshot 25 (Basics -> Preferences -> Logistics).
class CreateTripView extends StatefulWidget {
  const CreateTripView({
    super.key,
    required this.repository,
    this.initialDestination,
    this.initialStyle,
    this.initialBudget,
  });

  final TravelRepository repository;
  final String? initialDestination;
  final String? initialStyle;
  final double? initialBudget;

  @override
  State<CreateTripView> createState() => _CreateTripViewState();
}

class _CreateTripViewState extends State<CreateTripView> {
  late final CreateTripViewModel _vm;
  late final TextEditingController _destCtrl;
  late final TextEditingController _mobilityCtrl;
  late final TextEditingController _notesCtrl;

  @override
  void initState() {
    super.initState();
    _vm = CreateTripViewModel(
      repository: widget.repository,
      initialDestination: widget.initialDestination,
      initialStyle: widget.initialStyle,
      initialBudget: widget.initialBudget,
    );
    _destCtrl = TextEditingController(text: _vm.destination);
    _mobilityCtrl = TextEditingController();
    _notesCtrl = TextEditingController();

    final hasQuery =
        widget.initialDestination != null &&
        widget.initialDestination!.isNotEmpty;
    _vm.loadDefaults(applyAll: !hasQuery).then((_) {
      if (mounted &&
          _mobilityCtrl.text.isEmpty &&
          _vm.mobilityConcerns.isNotEmpty) {
        _mobilityCtrl.text = _vm.mobilityConcerns;
      }
    });
  }

  @override
  void dispose() {
    _destCtrl.dispose();
    _mobilityCtrl.dispose();
    _notesCtrl.dispose();
    _vm.dispose();
    super.dispose();
  }

  Future<void> _pickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 730)),
      initialDateRange: DateTimeRange(start: _vm.startDate, end: _vm.endDate),
    );
    if (picked != null) {
      _vm.setDates(picked.start, picked.end);
    }
  }

  Future<void> _submit() async {
    _vm.mobilityConcerns = _mobilityCtrl.text;
    _vm.additionalNotes = _notesCtrl.text;
    final created = await _vm.submit();
    if (created != null && mounted) {
      context.go('/app/trips/${created.trip.id}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _vm,
      builder: (context, _) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _StepProgressHeader(currentStep: _vm.step),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_vm.step == 1) _buildStep1(),
                        if (_vm.step == 2) _buildStep2(),
                        if (_vm.step == 3) _buildStep3(),
                        if (_vm.error != null) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.dangerLight,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              _vm.error!,
                              style: const TextStyle(color: AppColors.danger),
                            ),
                          ),
                        ],
                        const SizedBox(height: 28),
                        Row(
                          children: [
                            if (_vm.step > 1)
                              OutlinedButton.icon(
                                onPressed: _vm.isSubmitting
                                    ? null
                                    : _vm.previousStep,
                                icon: const Icon(
                                  Icons.arrow_back_rounded,
                                  size: 18,
                                ),
                                label: const Text('Previous'),
                              ),
                            const Spacer(),
                            if (_vm.step < 3)
                              ElevatedButton.icon(
                                onPressed: _vm.nextStep,
                                icon: const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 18,
                                ),
                                label: const Text('Next Step'),
                              )
                            else
                              ElevatedButton.icon(
                                onPressed: _vm.isSubmitting ? null : _submit,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.accent,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 16,
                                  ),
                                ),
                                icon: _vm.isSubmitting
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.auto_awesome_rounded,
                                        size: 18,
                                      ),
                                label: Text(
                                  _vm.isSubmitting
                                      ? 'Generating Itinerary...'
                                      : 'Generate Itinerary',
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
        );
      },
    );
  }

  Widget _buildStep1() {
    const quickCities = [
      'Hyderabad',
      'Jaipur',
      'Goa',
      'Manali',
      'Varanasi',
      'Kerala',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Essential Details',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Where are you heading and when would you like to travel?',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 22),
        Text(
          'DESTINATION',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _destCtrl,
          onChanged: _vm.setDestination,
          decoration: const InputDecoration(
            hintText: 'e.g., Hyderabad, Goa, Manali, Tokyo...',
            prefixIcon: Icon(Icons.place_outlined),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: quickCities
              .map(
                (city) => ActionChip(
                  label: Text(city),
                  onPressed: () {
                    _destCtrl.text = city;
                    _vm.setDestination(city);
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 22),
        Text(
          'TRAVEL DATES',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: _pickDateRange,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.canvas,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 19,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${formatShortDate(_vm.startDate)}  →  ${formatShortDate(_vm.endDate)}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${_vm.durationDays} days',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Vibe & Interests',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Shape the personality and pacing of your recommendations.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 22),
        Text(
          'TRAVEL STYLE',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: CreateTripViewModel.travelStyles.map((style) {
            final selected = _vm.travelStyle == style;
            return ChoiceChip(
              label: Text(
                style[0].toUpperCase() + style.substring(1),
              ),
              selected: selected,
              onSelected: (_) => _vm.setTravelStyle(style),
              selectedColor: AppColors.primaryLight,
            );
          }).toList(),
        ),
        const SizedBox(height: 22),
        Text(
          'ACTIVITY PACING',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 10),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'relaxed', label: Text('Relaxed')),
            ButtonSegment(value: 'moderate', label: Text('Moderate')),
            ButtonSegment(value: 'fast', label: Text('Fast')),
          ],
          selected: {_vm.pace},
          onSelectionChanged: (set) => _vm.setPace(set.first),
        ),
        const SizedBox(height: 22),
        Text(
          'CORE INTERESTS',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: CreateTripViewModel.interestOptions.map((interest) {
            final selected = _vm.interests.contains(interest);
            return FilterChip(
              label: Text(interest),
              selected: selected,
              onSelected: (_) => _vm.toggleInterest(interest),
              selectedColor: AppColors.primaryLight,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Final Logistics',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'The little details that make it feel tailored to you.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GROUP SIZE',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.canvas,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: _vm.groupSize > 1
                              ? () => _vm.setGroupSize(_vm.groupSize - 1)
                              : null,
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              '${_vm.groupSize} ${_vm.groupSize == 1 ? 'Person' : 'Travelers'}',
                              style: GoogleFonts.plusJakartaSans(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => _vm.setGroupSize(_vm.groupSize + 1),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DAILY BUDGET (INR): ${formatInr(_vm.budgetPerDayInr)}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Slider(
                    value: _vm.budgetPerDayInr.clamp(1000, 25000),
                    min: 1000,
                    max: 25000,
                    divisions: 48,
                    label: formatInr(_vm.budgetPerDayInr),
                    onChanged: _vm.setBudgetPerDay,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          'DIETARY RESTRICTIONS',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: CreateTripViewModel.dietaryOptions.map((item) {
            return FilterChip(
              label: Text(item),
              selected: _vm.dietaryRestrictions.contains(item),
              onSelected: (_) => _vm.toggleDietary(item),
            );
          }).toList(),
        ),
        const SizedBox(height: 18),
        TextField(
          controller: _mobilityCtrl,
          decoration: const InputDecoration(
            labelText: 'Mobility Considerations (Optional)',
            hintText: 'e.g., Step-free access, minimal steep stairs',
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _notesCtrl,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Additional Notes (Optional)',
            hintText:
                'e.g., Traveling with kids, sunrise photography, cafe hopping...',
          ),
        ),
      ],
    );
  }
}

class _StepProgressHeader extends StatelessWidget {
  const _StepProgressHeader({required this.currentStep});

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    const labels = ['BASICS', 'PREFERENCES', 'LOGISTICS'];

    return Row(
      children: List.generate(3, (idx) {
        final stepNum = idx + 1;
        final active = stepNum == currentStep;
        final done = stepNum < currentStep;
        return Expanded(
          child: Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: active
                    ? AppColors.primary
                    : (done ? AppColors.emerald : AppColors.border),
                child: done
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : Text(
                        '$stepNum',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: active ? Colors.white : AppColors.textMuted,
                        ),
                      ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  labels[idx],
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                    color: active ? AppColors.textPrimary : AppColors.textMuted,
                  ),
                ),
              ),
              if (idx < 2)
                Expanded(
                  child: Container(
                    height: 2,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    color: done ? AppColors.emerald : AppColors.border,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
