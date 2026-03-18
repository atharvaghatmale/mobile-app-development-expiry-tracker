import 'package:flutter/material.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'core/services/database_service.dart';
import 'core/services/notification_service.dart';
import 'package:workmanager/workmanager.dart';
import 'core/services/background_worker.dart';

void main() async {
  DatabaseService(); // initialize database
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService().init();

  Workmanager().initialize(
    callbackDispatcher,
    isInDebugMode: true,
  );

  Workmanager().registerPeriodicTask(
    "1",
    expiryCheckTask,
    frequency: const Duration(hours: 24),
  );

  runApp(const ExpiryTrackerApp());
}

class ExpiryTrackerApp extends StatelessWidget {
  const ExpiryTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expiry Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const DashboardScreen(),
    );
  }
}