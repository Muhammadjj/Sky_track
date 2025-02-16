part of 'managers.dart';

class DependenceManager {
  static final GetIt _getIt = GetIt.instance;

  static void init() {
    //* Register Weather App Repositories
    _getIt
      ..registerLazySingleton<HomeRepository>(HomeRepoImpl.new)
      ..registerLazySingleton<HoursForecastRepo>(HoursForecastRepoImpl.new)
      ..registerLazySingleton<DailyForeCastRepository>(
        DailyForeCastRepoImpl.new,
      );
    log('initialized Successfully', name: 'Dependency Manager');
  }

  static T get<T extends Object>() {
    return _getIt.get<T>();
  }
}
