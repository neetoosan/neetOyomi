import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:workmanager/workmanager.dart';
import 'src/app.dart';
import 'src/core/services/initialization_service.dart';
import 'src/core/utils/logger.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize logger
  Logger.init();
  
  try {
    // Initialize Hive for local storage
    await Hive.initFlutter();
    
    // Initialize core services
    await InitializationService.initialize();
    
    // Initialize notifications
    await _initializeNotifications();
    
    // Initialize work manager for background tasks
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false,
    );
    
    // It's better practice to request permissions when they are needed by a feature
    // rather than all at once on startup. For now, we will request the essential
    // notification permission. Other permissions like storage/media access should be
    // requested from the UI when the user tries to access that feature.
    await Permission.notification.request();
    
    // Set system UI overlay style
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ));
    
    runApp(
      const ProviderScope(
        child: NeetoyomiApp(),
      ),
    );
  } catch (e, stackTrace) {
    Logger.e('Failed to initialize app', error: e, stackTrace: stackTrace);
    
    // Run minimal error app
    runApp(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Failed to initialize app',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  e.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _initializeNotifications() async {
  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');
      
  const InitializationSettings initializationSettings =
      InitializationSettings(
    android: initializationSettingsAndroid,
  );
  
  await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onDidReceiveNotificationResponse: (NotificationResponse response) {
      // Handle notification tap
    },
  );
}

// Background task dispatcher
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    switch (task) {
      case 'libraryUpdate':
        // Perform library update
        break;
      case 'downloadChapters':
        // Download pending chapters/episodes
        break;
      default:
        break;
    }
    return Future.value(true);
  });
}
