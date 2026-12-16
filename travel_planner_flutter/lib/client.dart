import 'dart:async';

import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:travel_planner_client/travel_planner_client.dart';

final serverUrl = getServerUrl();

late final Client client;

Future<void> initializeClient() async {
  client = Client(await serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  if (kIsWeb) {
    client.cookieAuth = true;
  }
  try {
    await client.auth.initialize();
  } catch (e, st) {
    debugPrint('Auth initialization failed: $e\n$st');
  }
}
