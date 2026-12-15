import 'package:flutter/foundation.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/widgets/common_widgets.dart';

/// ViewModel handling trip detail loading, day regeneration, activity edits,
/// place bookmarking, sharing, and Markdown export.
class TripDetailViewModel extends ChangeNotifier {
  TripDetailViewModel({
    required this._repository,
    required this.tripId,
  });

  final TravelRepository _repository;
  final int tripId;

  TripWithItinerary? _detail;
  TripWithItinerary? get detail => _detail;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isBusy = false;
  bool get isBusy => _isBusy;

  String? _error;
  String? get error => _error;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _detail = await _repository.getTripDetail(tripId);
    } catch (e) {
      _error = friendlyError(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> regenerateFullItinerary() async {
    _isBusy = true;
    _error = null;
    notifyListeners();

    try {
      _detail = await _repository.generateItinerary(tripId);
    } catch (e) {
      _error = friendlyError(e);
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> regenerateDay({
    required int dayNumber,
    String? vibeFeedback,
    String? newPace,
  }) async {
    _isBusy = true;
    _error = null;
    notifyListeners();

    try {
      _detail = await _repository.regenerateDay(
        RegenerateDayInput(
          tripId: tripId,
          dayNumber: dayNumber,
          vibeFeedback: vibeFeedback,
          newPace: newPace,
        ),
      );
    } catch (e) {
      _error = friendlyError(e);
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> updateActivity({
    required int dayNumber,
    required int activityIndex,
    required ItineraryActivity updatedActivity,
  }) async {
    final current = _detail?.itinerary;
    if (current == null) return;

    _isBusy = true;
    _error = null;
    notifyListeners();

    try {
      final updatedDays = current.days.map((day) {
        if (day.dayNumber != dayNumber) return day;
        final acts = List<ItineraryActivity>.from(day.activities);
        acts[activityIndex] = updatedActivity;
        return day.copyWith(activities: acts);
      }).toList();

      _detail = await _repository.updateItinerary(tripId, updatedDays);
    } catch (e) {
      _error = friendlyError(e);
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<bool> savePlaceFromActivity(ItineraryActivity activity) async {
    final trip = _detail?.trip;
    if (trip == null) return false;
    try {
      await _repository.savePlace(
        SavedPlace(
          userId: trip.userId,
          tripId: trip.id,
          name: activity.title,
          destination: trip.destination,
          category: activity.slot.toUpperCase(),
          description: activity.description,
          durationMinutes: activity.durationMinutes,
          costDisplay: activity.costDisplay,
          imageUrl: trip.imageUrl,
        ),
      );
      return true;
    } catch (e) {
      _error = friendlyError(e);
      notifyListeners();
      return false;
    }
  }

  Future<String?> createShareToken() async {
    try {
      return await _repository.createShareLink(tripId);
    } catch (e) {
      _error = friendlyError(e);
      notifyListeners();
      return null;
    }
  }

  Future<bool> revokeShareLink() async {
    try {
      return await _repository.revokeShareLink(tripId);
    } catch (e) {
      _error = friendlyError(e);
      notifyListeners();
      return false;
    }
  }

  Future<String?> exportMarkdown() async {
    try {
      return await _repository.exportItineraryMarkdown(tripId);
    } catch (e) {
      _error = friendlyError(e);
      notifyListeners();
      return null;
    }
  }
}
