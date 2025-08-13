import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import '../utils/logger.dart';
import '../../features/settings/data/models/app_settings.dart';
import '../../features/library/data/models/manga_model.dart';
import '../../features/library/data/models/anime_model.dart';

class InitializationService {
  static Future<void> initialize() async {
    Logger.i('Starting app initialization...');

    try {
      // Initialize database directories
      await _initializeDirectories();
      
      // Register Hive adapters
      await _registerHiveAdapters();
      
      // Initialize local database
      await _initializeDatabase();
      
      Logger.i('App initialization completed successfully');
    } catch (e, stackTrace) {
      Logger.e('Failed to initialize app', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  static Future<void> _initializeDirectories() async {
    Logger.d('Initializing app directories...');
    
    final appDir = await getApplicationDocumentsDirectory();
    final cacheDir = await getTemporaryDirectory();
    
    Logger.d('App directory: ${appDir.path}');
    Logger.d('Cache directory: ${cacheDir.path}');
  }

  static Future<void> _registerHiveAdapters() async {
    Logger.d('Registering Hive adapters...');
    
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(AppSettingsAdapter());
    }
    
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(MangaModelAdapter());
    }
    
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(AnimeModelAdapter());
    }
  }

  static Future<void> _initializeDatabase() async {
    Logger.d('Initializing local database...');
    
    // Open Hive boxes
    await Hive.openBox<AppSettings>('settings');
    await Hive.openBox<MangaModel>('manga_library');
    await Hive.openBox<AnimeModel>('anime_library');
    await Hive.openBox('downloads');
    await Hive.openBox('reading_history');
    await Hive.openBox('watching_history');
    
    Logger.d('Database initialized successfully');
  }
}
