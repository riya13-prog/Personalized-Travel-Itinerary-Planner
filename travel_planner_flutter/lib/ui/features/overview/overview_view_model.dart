import 'package:flutter/foundation.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/widgets/common_widgets.dart';

/// ViewModel managing the Workspace Overview dashboard state.
class OverviewViewModel extends ChangeNotifier {
  OverviewViewModel({required this._repository});

  final TravelRepository _repository;

  DashboardSummary? _summary;
  DashboardSummary? get summary => _summary;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _summary = await _repository.getDashboardSummary();
    } catch (e) {
      _error = friendlyError(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteTrip(int tripId) async {
    try {
      final ok = await _repository.deleteTrip(tripId);
      if (ok) {
        await load();
      }
      return ok;
    } catch (e) {
      _error = friendlyError(e);
      notifyListeners();
      return false;
    }
  }
}
