import 'package:get_it/get_it.dart';
import 'package:learning/core/core.dart';
import 'package:learning/features/features.dart';

final getIt = GetIt.instance;

class GetItContainer {
  static Future<void> init() async {
    if (getIt.isRegistered<AppLogger>()) return;

    getIt.registerLazySingleton<AppLogger>(AppLogger.new);
    getIt.registerLazySingleton<AppPreferences>(() => AppPreferences(getIt<AppLogger>()));
    getIt.registerLazySingleton<ObjectBoxStore>(() => ObjectBoxStore(getIt<AppLogger>()));

    getIt.registerLazySingleton<SubjectsRepository>(
      () => SubjectsRepository(getIt<ObjectBoxStore>(), getIt<AppLogger>()),
    );
    getIt.registerLazySingleton<TopicsRepository>(
      () => TopicsRepository(getIt<ObjectBoxStore>(), getIt<AppLogger>()),
    );
    getIt.registerLazySingleton<LearningTasksRepository>(
      () => LearningTasksRepository(getIt<ObjectBoxStore>(), getIt<AppLogger>()),
    );

    getIt.registerLazySingleton<AppRouter>(AppRouter.new);

    getIt.registerFactory<SettingsVm>(
      () => SettingsVm(getIt<AppPreferences>(), getIt<AppLogger>()),
    );

    await getIt<AppPreferences>().init();
    await getIt<ObjectBoxStore>().init();

    await SeedService(
      subjectsRepo: getIt<SubjectsRepository>(),
      topicsRepo: getIt<TopicsRepository>(),
      tasksRepo: getIt<LearningTasksRepository>(),
      logger: getIt<AppLogger>(),
      prefs: getIt<AppPreferences>(),
    ).seedIfNeeded();
  }

  static void dispose() {
    if (getIt.isRegistered<ObjectBoxStore>()) {
      getIt<ObjectBoxStore>().dispose();
    }
    getIt.reset(dispose: false);
  }
}

