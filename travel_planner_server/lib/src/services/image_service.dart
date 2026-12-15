import 'dart:convert';

import 'package:http/http.dart' as http;

final http.Client _sharedImageHttpClient = http.Client();

/// Resolves destination and place imagery via Unsplash API (when configured)
/// with curated high-resolution fallback photography.
class ImageService {
  ImageService({http.Client? httpClient})
    : _httpClient = httpClient ?? _sharedImageHttpClient;

  final http.Client _httpClient;

  static const Map<String, String> _curatedDestinations = {
    'goa':
        'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?auto=format&fit=crop&w=1200&q=80',
    'jaipur':
        'https://images.unsplash.com/photo-1477587458883-47145ed94245?auto=format&fit=crop&w=1200&q=80',
    'leh ladakh':
        'https://images.unsplash.com/photo-1581793745862-99fde7fa73d2?auto=format&fit=crop&w=1200&q=80',
    'manali':
        'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?auto=format&fit=crop&w=1200&q=80',
    'mumbai':
        'https://images.unsplash.com/photo-1529253355930-ddbe423a2ac7?auto=format&fit=crop&w=1200&q=80',
    'varanasi':
        'https://images.unsplash.com/photo-1561361513-2d000a50f0dc?auto=format&fit=crop&w=1200&q=80',
    'udaipur':
        'https://images.unsplash.com/photo-1599661046289-e31897846e41?auto=format&fit=crop&w=1200&q=80',
    'delhi':
        'https://images.unsplash.com/photo-1587474260584-136574528ed5?auto=format&fit=crop&w=1200&q=80',
    'bengaluru':
        'https://images.unsplash.com/photo-1596176530529-78163a4f7af2?auto=format&fit=crop&w=1200&q=80',
    'kerala':
        'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?auto=format&fit=crop&w=1200&q=80',
    'rishikesh':
        'https://images.unsplash.com/photo-1545389336-cf090694435e?auto=format&fit=crop&w=1200&q=80',
    'hyderabad':
        'https://images.unsplash.com/photo-1572635148818-ef6fd45eb394?auto=format&fit=crop&w=1200&q=80',
  };

  static const String _defaultTravelImage =
      'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=1200&q=80';

  /// Returns a curated or live Unsplash image URL for [destination].
  Future<String> resolveDestinationImage(
    String destination, {
    String? unsplashAccessKey,
  }) async {
    final normalized = destination.trim().toLowerCase();
    for (final entry in _curatedDestinations.entries) {
      if (normalized.contains(entry.key)) {
        return entry.value;
      }
    }

    if (unsplashAccessKey != null && unsplashAccessKey.trim().isNotEmpty) {
      try {
        final uri = Uri.https('api.unsplash.com', '/search/photos', {
          'query': '$destination travel landscape',
          'per_page': '1',
          'orientation': 'landscape',
        });
        final response = await _httpClient
            .get(
              uri,
              headers: {
                'Authorization': 'Client-ID ${unsplashAccessKey.trim()}',
              },
            )
            .timeout(const Duration(seconds: 6));

        if (response.statusCode == 200) {
          final json = jsonDecode(response.body) as Map<String, dynamic>;
          final results = json['results'] as List<dynamic>?;
          if (results != null && results.isNotEmpty) {
            final first = results.first as Map<String, dynamic>;
            final urls = first['urls'] as Map<String, dynamic>?;
            final regular = urls?['regular'] as String?;
            if (regular != null &&
                regular.isNotEmpty &&
                regular.startsWith('https://')) {
              return regular;
            }
          }
        }
      } catch (_) {
        // Fall back to curated travel image if Unsplash is unavailable.
      }
    }

    return _defaultTravelImage;
  }

  /// Synchronous lookup for static catalog entries.
  static String curatedOrDefault(String destination) {
    final normalized = destination.trim().toLowerCase();
    for (final entry in _curatedDestinations.entries) {
      if (normalized.contains(entry.key)) {
        return entry.value;
      }
    }
    return _defaultTravelImage;
  }
}
