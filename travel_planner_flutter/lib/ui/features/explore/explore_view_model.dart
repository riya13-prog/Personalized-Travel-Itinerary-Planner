import 'package:flutter/foundation.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

import '../../../data/repositories/travel_repository.dart';
import '../../core/widgets/common_widgets.dart';

/// ViewModel managing vibe filtering and destination search on the Explore screen.
class ExploreViewModel extends ChangeNotifier {
  ExploreViewModel({required this._repository});

  final TravelRepository _repository;

  static const List<String> vibes = [
    'All',
    'Beach',
    'Mountain',
    'City',
    'Cultural',
    'Food',
    'Nightlife',
  ];

  String _selectedVibe = 'All';
  String get selectedVibe => _selectedVibe;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  List<DestinationInfo> _destinations = [];
  List<DestinationInfo> get destinations => _destinations;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _destinations = await _repository.listDestinations(
        vibe: _selectedVibe == 'All' ? null : _selectedVibe,
        query: _searchQuery.trim().isEmpty ? null : _searchQuery.trim(),
      );
    } catch (e) {
      _error = friendlyError(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectVibe(String vibe) async {
    _selectedVibe = vibe;
    await load();
  }

  Future<void> updateQuery(String query) async {
    _searchQuery = query;
    await load();
  }
}
