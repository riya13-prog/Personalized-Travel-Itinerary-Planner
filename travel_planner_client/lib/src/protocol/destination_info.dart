/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:travel_planner_client/src/protocol/protocol.dart' as _i4rll8dq;

/// Curated destination entry for the Explore & Popular Vibes view.
abstract class DestinationInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DestinationInfo._({
    required this.name,
    required this.country,
    required this.vibe,
    required this.tagline,
    required this.overview,
    required this.bestTime,
    required this.avgBudgetPerDayInr,
    required this.rating,
    required this.reviewsLabel,
    required this.priceTier,
    required this.highlights,
    required this.imageUrl,
  });

  factory DestinationInfo({
    required String name,
    required String country,
    required String vibe,
    required String tagline,
    required String overview,
    required String bestTime,
    required double avgBudgetPerDayInr,
    required double rating,
    required String reviewsLabel,
    required String priceTier,
    required List<String> highlights,
    required String imageUrl,
  }) = _DestinationInfoImpl;

  factory DestinationInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return DestinationInfo(
      name: jsonSerialization['name'] as String,
      country: jsonSerialization['country'] as String,
      vibe: jsonSerialization['vibe'] as String,
      tagline: jsonSerialization['tagline'] as String,
      overview: jsonSerialization['overview'] as String,
      bestTime: jsonSerialization['bestTime'] as String,
      avgBudgetPerDayInr: (jsonSerialization['avgBudgetPerDayInr'] as num)
          .toDouble(),
      rating: (jsonSerialization['rating'] as num).toDouble(),
      reviewsLabel: jsonSerialization['reviewsLabel'] as String,
      priceTier: jsonSerialization['priceTier'] as String,
      highlights: _i4rll8dq.Protocol().deserialize<List<String>>(
        jsonSerialization['highlights'],
      ),
      imageUrl: jsonSerialization['imageUrl'] as String,
    );
  }

  String name;

  String country;

  String vibe;

  String tagline;

  String overview;

  String bestTime;

  double avgBudgetPerDayInr;

  double rating;

  String reviewsLabel;

  String priceTier;

  List<String> highlights;

  String imageUrl;

  /// Returns a shallow copy of this [DestinationInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DestinationInfo copyWith({
    String? name,
    String? country,
    String? vibe,
    String? tagline,
    String? overview,
    String? bestTime,
    double? avgBudgetPerDayInr,
    double? rating,
    String? reviewsLabel,
    String? priceTier,
    List<String>? highlights,
    String? imageUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DestinationInfo',
      'name': name,
      'country': country,
      'vibe': vibe,
      'tagline': tagline,
      'overview': overview,
      'bestTime': bestTime,
      'avgBudgetPerDayInr': avgBudgetPerDayInr,
      'rating': rating,
      'reviewsLabel': reviewsLabel,
      'priceTier': priceTier,
      'highlights': highlights.toJson(),
      'imageUrl': imageUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DestinationInfo',
      'name': name,
      'country': country,
      'vibe': vibe,
      'tagline': tagline,
      'overview': overview,
      'bestTime': bestTime,
      'avgBudgetPerDayInr': avgBudgetPerDayInr,
      'rating': rating,
      'reviewsLabel': reviewsLabel,
      'priceTier': priceTier,
      'highlights': highlights.toJson(),
      'imageUrl': imageUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DestinationInfoImpl extends DestinationInfo {
  _DestinationInfoImpl({
    required String name,
    required String country,
    required String vibe,
    required String tagline,
    required String overview,
    required String bestTime,
    required double avgBudgetPerDayInr,
    required double rating,
    required String reviewsLabel,
    required String priceTier,
    required List<String> highlights,
    required String imageUrl,
  }) : super._(
         name: name,
         country: country,
         vibe: vibe,
         tagline: tagline,
         overview: overview,
         bestTime: bestTime,
         avgBudgetPerDayInr: avgBudgetPerDayInr,
         rating: rating,
         reviewsLabel: reviewsLabel,
         priceTier: priceTier,
         highlights: highlights,
         imageUrl: imageUrl,
       );

  /// Returns a shallow copy of this [DestinationInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DestinationInfo copyWith({
    String? name,
    String? country,
    String? vibe,
    String? tagline,
    String? overview,
    String? bestTime,
    double? avgBudgetPerDayInr,
    double? rating,
    String? reviewsLabel,
    String? priceTier,
    List<String>? highlights,
    String? imageUrl,
  }) {
    return DestinationInfo(
      name: name ?? this.name,
      country: country ?? this.country,
      vibe: vibe ?? this.vibe,
      tagline: tagline ?? this.tagline,
      overview: overview ?? this.overview,
      bestTime: bestTime ?? this.bestTime,
      avgBudgetPerDayInr: avgBudgetPerDayInr ?? this.avgBudgetPerDayInr,
      rating: rating ?? this.rating,
      reviewsLabel: reviewsLabel ?? this.reviewsLabel,
      priceTier: priceTier ?? this.priceTier,
      highlights: highlights ?? this.highlights.map((e0) => e0).toList(),
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
