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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:travel_planner_server/src/generated/destination_info.dart'
    as _i3sjol9u;
import 'package:travel_planner_server/src/generated/itinerary_day.dart'
    as _ioisw5b2;
import 'package:travel_planner_server/src/generated/saved_place.dart'
    as _irlh5v7j;
import 'package:travel_planner_server/src/generated/trip.dart' as _i1ofivqo;
import 'create_trip_input.dart' as _idhc7zgw;
import 'dashboard_summary.dart' as _ijes90i9;
import 'destination_info.dart' as _i73e9ial;
import 'itinerary.dart' as _igsx5olj;
import 'itinerary_activity.dart' as _izv7fp42;
import 'itinerary_day.dart' as _ijdrw340;
import 'preference.dart' as _iyrmj0mo;
import 'public_shared_trip.dart' as _i36fqrh8;
import 'rate_limit_counter.dart' as _i6yhx6i0;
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
export 'rate_limit_counter.dart';
export 'regenerate_day_input.dart';
export 'saved_place.dart';
export 'travel_planner_exception.dart';
export 'trip.dart';
export 'trip_history.dart';
export 'trip_with_itinerary.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_idhc7zgw.CreateTripInput>,
          _is.getType<_ijes90i9.DashboardSummary>,
          _is.getType<_i73e9ial.DestinationInfo>,
          _is.getType<_igsx5olj.Itinerary>,
          _is.getType<_izv7fp42.ItineraryActivity>,
          _is.getType<_ijdrw340.ItineraryDay>,
          _is.getType<_iyrmj0mo.Preference>,
          _is.getType<_i36fqrh8.PublicSharedTrip>,
          _is.getType<_i6yhx6i0.RateLimitCounter>,
          _is.getType<_iaodoti5.RegenerateDayInput>,
          _is.getType<_i38o910c.SavedPlace>,
          _is.getType<_in2oluff.TravelPlannerException>,
          _is.getType<_itnschwf.Trip>,
          _is.getType<_iy8u7mc8.TripHistory>,
          _is.getType<_i3eg6yz1.TripWithItinerary>,
          _is.getType<_idhc7zgw.CreateTripInput?>,
          _is.getType<_ijes90i9.DashboardSummary?>,
          _is.getType<_i73e9ial.DestinationInfo?>,
          _is.getType<_igsx5olj.Itinerary?>,
          _is.getType<_izv7fp42.ItineraryActivity?>,
          _is.getType<_ijdrw340.ItineraryDay?>,
          _is.getType<_iyrmj0mo.Preference?>,
          _is.getType<_i36fqrh8.PublicSharedTrip?>,
          _is.getType<_i6yhx6i0.RateLimitCounter?>,
          _is.getType<_iaodoti5.RegenerateDayInput?>,
          _is.getType<_i38o910c.SavedPlace?>,
          _is.getType<_in2oluff.TravelPlannerException?>,
          _is.getType<_itnschwf.Trip?>,
          _is.getType<_iy8u7mc8.TripHistory?>,
          _is.getType<_i3eg6yz1.TripWithItinerary?>,
          _is.getType<List<String>>,
          _is.getType<List<_itnschwf.Trip>>,
          _is.getType<List<_iy8u7mc8.TripHistory>>,
          _is.getType<List<_ijdrw340.ItineraryDay>>,
          _is.getType<List<_izv7fp42.ItineraryActivity>>,
          _is.getType<List<_i3sjol9u.DestinationInfo>>,
          _is.getType<List<_irlh5v7j.SavedPlace>>,
          _is.getType<List<_ioisw5b2.ItineraryDay>>,
          _is.getType<List<_i1ofivqo.Trip>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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
          'RateLimitCounter',
          'RegenerateDayInput',
          'SavedPlace',
          'TravelPlannerException',
          'Trip',
          'TripHistory',
          'TripWithItinerary',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'itinerary',
      dartName: 'Itinerary',
      schema: 'public',
      module: 'travel_planner',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'tripId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'days',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:ItineraryDay>',
        ),
        _isp.ColumnDefinition(
          name: 'aiProviderUsed',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'promptUsed',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'itinerary_fk_0',
          columns: ['tripId'],
          referenceTable: 'trip',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'itinerary_trip_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tripId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'itinerary_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'preference',
      dartName: 'Preference',
      schema: 'public',
      module: 'travel_planner',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'preferredStyles',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'favoriteInterests',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'defaultPace',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'moderate\'',
        ),
        _isp.ColumnDefinition(
          name: 'defaultBudgetPerDayInr',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '3500.0',
        ),
        _isp.ColumnDefinition(
          name: 'dietaryRestrictions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'mobilityConcerns',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'preference_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'saved_place',
      dartName: 'SavedPlace',
      schema: 'public',
      module: 'travel_planner',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'tripId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'durationMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'costDisplay',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'saved_place_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'trip',
      dartName: 'Trip',
      schema: 'public',
      module: 'travel_planner',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'destination',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'startDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'endDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'durationDays',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'travelStyle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'interests',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'groupSize',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pace',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'budgetPerDayInr',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'totalEstimatedCost',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dietaryRestrictions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'mobilityConcerns',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'additionalNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'planned\'',
        ),
        _isp.ColumnDefinition(
          name: 'shareToken',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isPublic',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'trip_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'trip_share_token_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'shareToken',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'trip_history',
      dartName: 'TripHistory',
      schema: 'public',
      module: 'travel_planner',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'tripId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'details',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'trip_history_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'trip_history_trip_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tripId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _i6yhx6i0.RateLimitCounter) {
      return _i6yhx6i0.RateLimitCounter.fromJson(data) as T;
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
    if (t == _is.getType<_idhc7zgw.CreateTripInput?>()) {
      return (data != null ? _idhc7zgw.CreateTripInput.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i73e9ial.DestinationInfo?>()) {
      return (data != null ? _i73e9ial.DestinationInfo.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igsx5olj.Itinerary?>()) {
      return (data != null ? _igsx5olj.Itinerary.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izv7fp42.ItineraryActivity?>()) {
      return (data != null ? _izv7fp42.ItineraryActivity.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijdrw340.ItineraryDay?>()) {
      return (data != null ? _ijdrw340.ItineraryDay.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iyrmj0mo.Preference?>()) {
      return (data != null ? _iyrmj0mo.Preference.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i36fqrh8.PublicSharedTrip?>()) {
      return (data != null ? _i36fqrh8.PublicSharedTrip.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6yhx6i0.RateLimitCounter?>()) {
      return (data != null ? _i6yhx6i0.RateLimitCounter.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iaodoti5.RegenerateDayInput?>()) {
      return (data != null ? _iaodoti5.RegenerateDayInput.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i38o910c.SavedPlace?>()) {
      return (data != null ? _i38o910c.SavedPlace.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_in2oluff.TravelPlannerException?>()) {
      return (data != null
              ? _in2oluff.TravelPlannerException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itnschwf.Trip?>()) {
      return (data != null ? _itnschwf.Trip.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iy8u7mc8.TripHistory?>()) {
      return (data != null ? _iy8u7mc8.TripHistory.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3eg6yz1.TripWithItinerary?>()) {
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
    if (t == List<_i3sjol9u.DestinationInfo>) {
      return (data as List)
              .map((e) => deserialize<_i3sjol9u.DestinationInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_irlh5v7j.SavedPlace>) {
      return (data as List)
              .map((e) => deserialize<_irlh5v7j.SavedPlace>(e))
              .toList()
          as T;
    }
    if (t == List<_ioisw5b2.ItineraryDay>) {
      return (data as List)
              .map((e) => deserialize<_ioisw5b2.ItineraryDay>(e))
              .toList()
          as T;
    }
    if (t == List<_i1ofivqo.Trip>) {
      return (data as List).map((e) => deserialize<_i1ofivqo.Trip>(e)).toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
      _i6yhx6i0.RateLimitCounter => 'RateLimitCounter',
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
      case _i6yhx6i0.RateLimitCounter():
        return 'RateLimitCounter';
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName == 'RateLimitCounter') {
      return deserialize<_i6yhx6i0.RateLimitCounter>(data['data']);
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('travel_planner', this);
    _iacs.Protocol().registerHostProtocol('travel_planner', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _igsx5olj.Itinerary:
        return _igsx5olj.Itinerary.t;
      case _iyrmj0mo.Preference:
        return _iyrmj0mo.Preference.t;
      case _i38o910c.SavedPlace:
        return _i38o910c.SavedPlace.t;
      case _itnschwf.Trip:
        return _itnschwf.Trip.t;
      case _iy8u7mc8.TripHistory:
        return _iy8u7mc8.TripHistory.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
