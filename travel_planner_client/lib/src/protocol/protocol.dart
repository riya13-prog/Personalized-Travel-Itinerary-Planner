/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:travel_planner_client/src/protocol/destination_info.dart'
    as _iywl9tms;
import 'package:travel_planner_client/src/protocol/itinerary_day.dart'
    as _ivxiqpge;
import 'package:travel_planner_client/src/protocol/saved_place.dart'
    as _ire2lsep;
import 'package:travel_planner_client/src/protocol/trip.dart' as _izstin9l;
import 'create_trip_input.dart' as _idhc7zgw;
import 'dashboard_summary.dart' as _ijes90i9;
import 'destination_info.dart' as _i73e9ial;
import 'itinerary.dart' as _igsx5olj;
import 'itinerary_activity.dart' as _izv7fp42;
import 'itinerary_day.dart' as _ijdrw340;
import 'preference.dart' as _iyrmj0mo;
import 'public_shared_trip.dart' as _i36fqrh8;
import 'regenerate_day_input.dart' as _iaodoti5;
import 'saved_place.dart' as _i38o910c;
import 'travel_planner_exception.dart' as _in2oluff;
import 'trip.dart' as _itnschwf;
import 'trip_history.dart' as _iy8u7mc8;
import 'trip_with_itinerary.dart' as _i3eg6yz1;
export 'create_trip_input.dart';
export 'dashboard_summary.dart';
export 'destination_info.dart';
export 'itinerary.dart';
export 'itinerary_activity.dart';
export 'itinerary_day.dart';
export 'preference.dart';
export 'public_shared_trip.dart';
export 'regenerate_day_input.dart';
export 'saved_place.dart';
export 'travel_planner_exception.dart';
export 'trip.dart';
export 'trip_history.dart';
export 'trip_with_itinerary.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_idhc7zgw.CreateTripInput>,
          _isc.getType<_ijes90i9.DashboardSummary>,
          _isc.getType<_i73e9ial.DestinationInfo>,
          _isc.getType<_igsx5olj.Itinerary>,
          _isc.getType<_izv7fp42.ItineraryActivity>,
          _isc.getType<_ijdrw340.ItineraryDay>,
          _isc.getType<_iyrmj0mo.Preference>,
          _isc.getType<_i36fqrh8.PublicSharedTrip>,
          _isc.getType<_iaodoti5.RegenerateDayInput>,
          _isc.getType<_i38o910c.SavedPlace>,
          _isc.getType<_in2oluff.TravelPlannerException>,
          _isc.getType<_itnschwf.Trip>,
          _isc.getType<_iy8u7mc8.TripHistory>,
          _isc.getType<_i3eg6yz1.TripWithItinerary>,
          _isc.getType<_idhc7zgw.CreateTripInput?>,
          _isc.getType<_ijes90i9.DashboardSummary?>,
          _isc.getType<_i73e9ial.DestinationInfo?>,
          _isc.getType<_igsx5olj.Itinerary?>,
          _isc.getType<_izv7fp42.ItineraryActivity?>,
          _isc.getType<_ijdrw340.ItineraryDay?>,
          _isc.getType<_iyrmj0mo.Preference?>,
          _isc.getType<_i36fqrh8.PublicSharedTrip?>,
          _isc.getType<_iaodoti5.RegenerateDayInput?>,
          _isc.getType<_i38o910c.SavedPlace?>,
          _isc.getType<_in2oluff.TravelPlannerException?>,
          _isc.getType<_itnschwf.Trip?>,
          _isc.getType<_iy8u7mc8.TripHistory?>,
          _isc.getType<_i3eg6yz1.TripWithItinerary?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_itnschwf.Trip>>,
          _isc.getType<List<_iy8u7mc8.TripHistory>>,
          _isc.getType<List<_ijdrw340.ItineraryDay>>,
          _isc.getType<List<_izv7fp42.ItineraryActivity>>,
          _isc.getType<List<_iywl9tms.DestinationInfo>>,
          _isc.getType<List<_ire2lsep.SavedPlace>>,
          _isc.getType<List<_ivxiqpge.ItineraryDay>>,
          _isc.getType<List<_izstin9l.Trip>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'CreateTripInput',
          'DashboardSummary',
          'DestinationInfo',
          'Itinerary',
          'ItineraryActivity',
          'ItineraryDay',
          'Preference',
          'PublicSharedTrip',
          'RegenerateDayInput',
          'SavedPlace',
          'TravelPlannerException',
          'Trip',
          'TripHistory',
          'TripWithItinerary',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _idhc7zgw.CreateTripInput) {
      return _idhc7zgw.CreateTripInput.fromJson(data) as T;
    }
    if (t == _ijes90i9.DashboardSummary) {
      return _ijes90i9.DashboardSummary.fromJson(data) as T;
    }
    if (t == _i73e9ial.DestinationInfo) {
      return _i73e9ial.DestinationInfo.fromJson(data) as T;
    }
    if (t == _igsx5olj.Itinerary) {
      return _igsx5olj.Itinerary.fromJson(data) as T;
    }
    if (t == _izv7fp42.ItineraryActivity) {
      return _izv7fp42.ItineraryActivity.fromJson(data) as T;
    }
    if (t == _ijdrw340.ItineraryDay) {
      return _ijdrw340.ItineraryDay.fromJson(data) as T;
    }
    if (t == _iyrmj0mo.Preference) {
      return _iyrmj0mo.Preference.fromJson(data) as T;
    }
    if (t == _i36fqrh8.PublicSharedTrip) {
      return _i36fqrh8.PublicSharedTrip.fromJson(data) as T;
    }
    if (t == _iaodoti5.RegenerateDayInput) {
      return _iaodoti5.RegenerateDayInput.fromJson(data) as T;
    }
    if (t == _i38o910c.SavedPlace) {
      return _i38o910c.SavedPlace.fromJson(data) as T;
    }
    if (t == _in2oluff.TravelPlannerException) {
      return _in2oluff.TravelPlannerException.fromJson(data) as T;
    }
    if (t == _itnschwf.Trip) {
      return _itnschwf.Trip.fromJson(data) as T;
    }
    if (t == _iy8u7mc8.TripHistory) {
      return _iy8u7mc8.TripHistory.fromJson(data) as T;
    }
    if (t == _i3eg6yz1.TripWithItinerary) {
      return _i3eg6yz1.TripWithItinerary.fromJson(data) as T;
    }
    if (t == _isc.getType<_idhc7zgw.CreateTripInput?>()) {
      return (data != null ? _idhc7zgw.CreateTripInput.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i73e9ial.DestinationInfo?>()) {
      return (data != null ? _i73e9ial.DestinationInfo.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igsx5olj.Itinerary?>()) {
      return (data != null ? _igsx5olj.Itinerary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izv7fp42.ItineraryActivity?>()) {
      return (data != null ? _izv7fp42.ItineraryActivity.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijdrw340.ItineraryDay?>()) {
      return (data != null ? _ijdrw340.ItineraryDay.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iyrmj0mo.Preference?>()) {
      return (data != null ? _iyrmj0mo.Preference.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i36fqrh8.PublicSharedTrip?>()) {
      return (data != null ? _i36fqrh8.PublicSharedTrip.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iaodoti5.RegenerateDayInput?>()) {
      return (data != null ? _iaodoti5.RegenerateDayInput.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i38o910c.SavedPlace?>()) {
      return (data != null ? _i38o910c.SavedPlace.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_in2oluff.TravelPlannerException?>()) {
      return (data != null
              ? _in2oluff.TravelPlannerException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itnschwf.Trip?>()) {
      return (data != null ? _itnschwf.Trip.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy8u7mc8.TripHistory?>()) {
      return (data != null ? _iy8u7mc8.TripHistory.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3eg6yz1.TripWithItinerary?>()) {
      return (data != null ? _i3eg6yz1.TripWithItinerary.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_itnschwf.Trip>) {
      return (data as List).map((e) => deserialize<_itnschwf.Trip>(e)).toList()
          as T;
    }
    if (t == List<_iy8u7mc8.TripHistory>) {
      return (data as List)
              .map((e) => deserialize<_iy8u7mc8.TripHistory>(e))
              .toList()
          as T;
    }
    if (t == List<_ijdrw340.ItineraryDay>) {
      return (data as List)
              .map((e) => deserialize<_ijdrw340.ItineraryDay>(e))
              .toList()
          as T;
    }
    if (t == List<_izv7fp42.ItineraryActivity>) {
      return (data as List)
              .map((e) => deserialize<_izv7fp42.ItineraryActivity>(e))
              .toList()
          as T;
    }
    if (t == List<_iywl9tms.DestinationInfo>) {
      return (data as List)
              .map((e) => deserialize<_iywl9tms.DestinationInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_ire2lsep.SavedPlace>) {
      return (data as List)
              .map((e) => deserialize<_ire2lsep.SavedPlace>(e))
              .toList()
          as T;
    }
    if (t == List<_ivxiqpge.ItineraryDay>) {
      return (data as List)
              .map((e) => deserialize<_ivxiqpge.ItineraryDay>(e))
              .toList()
          as T;
    }
    if (t == List<_izstin9l.Trip>) {
      return (data as List).map((e) => deserialize<_izstin9l.Trip>(e)).toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _idhc7zgw.CreateTripInput => 'CreateTripInput',
      _ijes90i9.DashboardSummary => 'DashboardSummary',
      _i73e9ial.DestinationInfo => 'DestinationInfo',
      _igsx5olj.Itinerary => 'Itinerary',
      _izv7fp42.ItineraryActivity => 'ItineraryActivity',
      _ijdrw340.ItineraryDay => 'ItineraryDay',
      _iyrmj0mo.Preference => 'Preference',
      _i36fqrh8.PublicSharedTrip => 'PublicSharedTrip',
      _iaodoti5.RegenerateDayInput => 'RegenerateDayInput',
      _i38o910c.SavedPlace => 'SavedPlace',
      _in2oluff.TravelPlannerException => 'TravelPlannerException',
      _itnschwf.Trip => 'Trip',
      _iy8u7mc8.TripHistory => 'TripHistory',
      _i3eg6yz1.TripWithItinerary => 'TripWithItinerary',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'travel_planner.',
        '',
      );
    }

    switch (data) {
      case _idhc7zgw.CreateTripInput():
        return 'CreateTripInput';
      case _ijes90i9.DashboardSummary():
        return 'DashboardSummary';
      case _i73e9ial.DestinationInfo():
        return 'DestinationInfo';
      case _igsx5olj.Itinerary():
        return 'Itinerary';
      case _izv7fp42.ItineraryActivity():
        return 'ItineraryActivity';
      case _ijdrw340.ItineraryDay():
        return 'ItineraryDay';
      case _iyrmj0mo.Preference():
        return 'Preference';
      case _i36fqrh8.PublicSharedTrip():
        return 'PublicSharedTrip';
      case _iaodoti5.RegenerateDayInput():
        return 'RegenerateDayInput';
      case _i38o910c.SavedPlace():
        return 'SavedPlace';
      case _in2oluff.TravelPlannerException():
        return 'TravelPlannerException';
      case _itnschwf.Trip():
        return 'Trip';
      case _iy8u7mc8.TripHistory():
        return 'TripHistory';
      case _i3eg6yz1.TripWithItinerary():
        return 'TripWithItinerary';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CreateTripInput') {
      return deserialize<_idhc7zgw.CreateTripInput>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_ijes90i9.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'DestinationInfo') {
      return deserialize<_i73e9ial.DestinationInfo>(data['data']);
    }
    if (dataClassName == 'Itinerary') {
      return deserialize<_igsx5olj.Itinerary>(data['data']);
    }
    if (dataClassName == 'ItineraryActivity') {
      return deserialize<_izv7fp42.ItineraryActivity>(data['data']);
    }
    if (dataClassName == 'ItineraryDay') {
      return deserialize<_ijdrw340.ItineraryDay>(data['data']);
    }
    if (dataClassName == 'Preference') {
      return deserialize<_iyrmj0mo.Preference>(data['data']);
    }
    if (dataClassName == 'PublicSharedTrip') {
      return deserialize<_i36fqrh8.PublicSharedTrip>(data['data']);
    }
    if (dataClassName == 'RegenerateDayInput') {
      return deserialize<_iaodoti5.RegenerateDayInput>(data['data']);
    }
    if (dataClassName == 'SavedPlace') {
      return deserialize<_i38o910c.SavedPlace>(data['data']);
    }
    if (dataClassName == 'TravelPlannerException') {
      return deserialize<_in2oluff.TravelPlannerException>(data['data']);
    }
    if (dataClassName == 'Trip') {
      return deserialize<_itnschwf.Trip>(data['data']);
    }
    if (dataClassName == 'TripHistory') {
      return deserialize<_iy8u7mc8.TripHistory>(data['data']);
    }
    if (dataClassName == 'TripWithItinerary') {
      return deserialize<_i3eg6yz1.TripWithItinerary>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('travel_planner', this);
    _iacc.Protocol().registerHostProtocol('travel_planner', this);
  }

  @override
  String getModuleName() => 'travel_planner';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
