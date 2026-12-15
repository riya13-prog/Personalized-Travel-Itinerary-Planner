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

/// A single scheduled activity within a day of an itinerary.
abstract class ItineraryActivity
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ItineraryActivity._({
    required this.slot,
    required this.title,
    required this.description,
    required this.locationName,
    required this.durationMinutes,
    required this.estimatedCostInr,
    required this.costDisplay,
    required this.category,
    this.imageUrl,
  });

  factory ItineraryActivity({
    required String slot,
    required String title,
    required String description,
    required String locationName,
    required int durationMinutes,
    required double estimatedCostInr,
    required String costDisplay,
    required String category,
    String? imageUrl,
  }) = _ItineraryActivityImpl;

  factory ItineraryActivity.fromJson(Map<String, dynamic> jsonSerialization) {
    return ItineraryActivity(
      slot: jsonSerialization['slot'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      locationName: jsonSerialization['locationName'] as String,
      durationMinutes: jsonSerialization['durationMinutes'] as int,
      estimatedCostInr: (jsonSerialization['estimatedCostInr'] as num)
          .toDouble(),
      costDisplay: jsonSerialization['costDisplay'] as String,
      category: jsonSerialization['category'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
    );
  }

  String slot;

  String title;

  String description;

  String locationName;

  int durationMinutes;

  double estimatedCostInr;

  String costDisplay;

  String category;

  String? imageUrl;

  /// Returns a shallow copy of this [ItineraryActivity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ItineraryActivity copyWith({
    String? slot,
    String? title,
    String? description,
    String? locationName,
    int? durationMinutes,
    double? estimatedCostInr,
    String? costDisplay,
    String? category,
    String? imageUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ItineraryActivity',
      'slot': slot,
      'title': title,
      'description': description,
      'locationName': locationName,
      'durationMinutes': durationMinutes,
      'estimatedCostInr': estimatedCostInr,
      'costDisplay': costDisplay,
      'category': category,
      if (imageUrl != null) 'imageUrl': imageUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ItineraryActivity',
      'slot': slot,
      'title': title,
      'description': description,
      'locationName': locationName,
      'durationMinutes': durationMinutes,
      'estimatedCostInr': estimatedCostInr,
      'costDisplay': costDisplay,
      'category': category,
      if (imageUrl != null) 'imageUrl': imageUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItineraryActivityImpl extends ItineraryActivity {
  _ItineraryActivityImpl({
    required String slot,
    required String title,
    required String description,
    required String locationName,
    required int durationMinutes,
    required double estimatedCostInr,
    required String costDisplay,
    required String category,
    String? imageUrl,
  }) : super._(
         slot: slot,
         title: title,
         description: description,
         locationName: locationName,
         durationMinutes: durationMinutes,
         estimatedCostInr: estimatedCostInr,
         costDisplay: costDisplay,
         category: category,
         imageUrl: imageUrl,
       );

  /// Returns a shallow copy of this [ItineraryActivity]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ItineraryActivity copyWith({
    String? slot,
    String? title,
    String? description,
    String? locationName,
    int? durationMinutes,
    double? estimatedCostInr,
    String? costDisplay,
    String? category,
    Object? imageUrl = _Undefined,
  }) {
    return ItineraryActivity(
      slot: slot ?? this.slot,
      title: title ?? this.title,
      description: description ?? this.description,
      locationName: locationName ?? this.locationName,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      estimatedCostInr: estimatedCostInr ?? this.estimatedCostInr,
      costDisplay: costDisplay ?? this.costDisplay,
      category: category ?? this.category,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
    );
  }
}
