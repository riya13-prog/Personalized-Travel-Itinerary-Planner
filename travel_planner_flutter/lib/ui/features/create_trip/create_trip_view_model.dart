import 'package:flutter/foundation.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/widgets/common_widgets.dart';

/// ViewModel managing the 3-step Trip Creation wizard.
class CreateTripViewModel extends ChangeNotifier {
  CreateTripViewModel({
    required this._repository,
    String? initialDestination,
    String? initialStyle,
    double? initialBudget,
  }) {
    if (initialDestination != null && initialDestination.isNotEmpty) {
      destination = initialDestination;
    }
    if (initialStyle != null && initialStyle.isNotEmpty) {
      travelStyle = initialStyle;
    }
    if (initialBudget != null && initialBudget > 0) {
      budgetPerDayInr = initialBudget;
    }
  }

  final TravelRepository _repository;

  static const List<String> travelStyles = [
    'cultural',
    'relaxed',
    'adventure',
    'luxury',
    'budget',
    'beach',
    'mountain',
    'food',
  ];

  static const List<String> interestOptions = [
    'Food',
    'History',
    'Nature',
    'Art',
    'Nightlife',
    'Shopping',
    'Photography',
    'Wellness',
  ];

  static const List<String> paceOptions = ['relaxed', 'moderate', 'fast'];

  static const List<String> dietaryOptions = [
    'Vegetarian',
    'Vegan',
    'Halal',
    'Gluten-Free',
    'Jain',
  ];

  int _step = 1;
  int get step => _step;

  String destination = '';
  DateTime startDate = DateTime.now().add(const Duration(days: 7));
  DateTime endDate = DateTime.now().add(const Duration(days: 9));
  String travelStyle = 'cultural';
  final Set<String> interests = {'Food', 'History', 'Nature'};
  String pace = 'moderate';
  int groupSize = 2;
  double budgetPerDayInr = 3500;
  final Set<String> dietaryRestrictions = {};
  String mobilityConcerns = '';
  String additionalNotes = '';

  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  String? _error;
  String? get error => _error;

  int get durationDays =>
      (endDate.difference(startDate).inDays + 1).clamp(1, 30);

  /// Loads user preference defaults when no query overrides were passed.
  Future<void> loadDefaults({bool applyAll = true}) async {
    if (!applyAll) return;
    try {
      final prefs = await _repository.getPreferences();
      if (prefs.preferredStyles.isNotEmpty) {
        travelStyle = prefs.preferredStyles.first;
      }
      if (prefs.favoriteInterests.isNotEmpty) {
        interests
          ..clear()
          ..addAll(prefs.favoriteInterests);
      }
      pace = prefs.defaultPace;
      budgetPerDayInr = prefs.defaultBudgetPerDayInr;
      dietaryRestrictions
        ..clear()
        ..addAll(prefs.dietaryRestrictions);
      mobilityConcerns = prefs.mobilityConcerns ?? '';
      notifyListeners();
    } catch (_) {
      // Non-fatal: defaults remain usable.
    }
  }

  void setDestination(String value) {
    destination = value;
    _error = null;
    notifyListeners();
  }

  void setDates(DateTime start, DateTime end) {
    startDate = start;
    endDate = end.isBefore(start) ? start : end;
    notifyListeners();
  }

  void setTravelStyle(String style) {
    travelStyle = style;
    notifyListeners();
  }

  void toggleInterest(String interest) {
    if (interests.contains(interest)) {
      interests.remove(interest);
    } else {
      interests.add(interest);
    }
    notifyListeners();
  }

  void setPace(String value) {
    pace = value;
    notifyListeners();
  }

  void setGroupSize(int value) {
    groupSize = value.clamp(1, 20);
    notifyListeners();
  }

  void setBudgetPerDay(double value) {
    budgetPerDayInr = value.clamp(500, 100000);
    notifyListeners();
  }

  void toggleDietary(String item) {
    if (dietaryRestrictions.contains(item)) {
      dietaryRestrictions.remove(item);
    } else {
      dietaryRestrictions.add(item);
    }
    notifyListeners();
  }

  void nextStep() {
    if (_step == 1 && destination.trim().isEmpty) {
      _error = 'Please enter a destination before continuing.';
      notifyListeners();
      return;
    }
    _error = null;
    if (_step < 3) {
      _step++;
      notifyListeners();
    }
  }

  void previousStep() {
    _error = null;
    if (_step > 1) {
      _step--;
      notifyListeners();
    }
  }

  Future<TripWithItinerary?> submit() async {
    if (destination.trim().isEmpty) {
      _error = 'Destination is required.';
      notifyListeners();
      return null;
    }

    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      final input = CreateTripInput(
        destination: destination.trim(),
        startDate: DateTime.utc(startDate.year, startDate.month, startDate.day),
        endDate: DateTime.utc(endDate.year, endDate.month, endDate.day),
        travelStyle: travelStyle,
        interests: interests.toList(),
        groupSize: groupSize,
        pace: pace,
        budgetPerDayInr: budgetPerDayInr,
        dietaryRestrictions: dietaryRestrictions.toList(),
        mobilityConcerns: mobilityConcerns.trim().isEmpty
            ? null
            : mobilityConcerns.trim(),
        additionalNotes: additionalNotes.trim().isEmpty
            ? null
            : additionalNotes.trim(),
      );
      return await _repository.createTrip(input);
    } catch (e) {
      _error = friendlyError(e);
      return null;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}
