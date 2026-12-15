// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';

import 'client.dart';
import 'data/repositories/travel_repository.dart';
import 'router/app_router.dart';
import 'ui/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  await initializeClient();
  final repository = ServerpodTravelRepository(client: client);
  runApp(TravelPlannerApp(repository: repository));
}

class TravelPlannerApp extends StatefulWidget {
  const TravelPlannerApp({super.key, required this.repository});

  final TravelRepository repository;

  @override
  State<TravelPlannerApp> createState() => _TravelPlannerAppState();
}

class _TravelPlannerAppState extends State<TravelPlannerApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = buildAppRouter(widget.repository);
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'TravelPlanner — AI Personalized Itineraries',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: _router,
    );
  }
}
