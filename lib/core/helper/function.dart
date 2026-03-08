import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'package:world_weather/core/Keys/app_keys.dart';
import 'package:world_weather/core/manager/managers.dart';
import 'package:world_weather/export/export.dart';
import 'package:world_weather/feature/Home/Data/Hive_Models/current_weather_data_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/Hive_Model/daily_weather_data_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/Hive_Model/hourly_weather_data_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/Hive_Model/open_meteo_hourly_response_model.dart';
import 'package:world_weather/feature/daily_forCast/data/Hive_Model/open_meteo_daily_response_hive.dart';
import 'package:world_weather/firebase_options.dart';

//* Function to check if a variable is not null
T isNotNull<T>({required T variable}) {
  return variable ?? -1 as T;
}

//* Function to calculate the average of two values
num calculateAverage({required dynamic value1, required dynamic value2}) {
  return ((isNotNull<num>(
            variable: value1 as num,
          )) +
          (isNotNull<num>(variable: value2 as num))) /
      2;
}

//* Function to check if a property in an object is null
bool isNulls({required String property, dynamic object}) {
  final propertyParts = property.split('.');
  dynamic currentObject = object;

  for (final part in propertyParts) {
    if (currentObject == null) {
      return true;
    }

    if (currentObject is Map) {
      currentObject = currentObject[part];
    } else if (currentObject is List) {
      final index = int.tryParse(part);
      if (index != null && index >= 0 && index < currentObject.length) {
        currentObject = currentObject[index];
      } else {
        return true;
      }
    } else {
      return true;
    }
  }
  return false;
}

//* Background message handler for Firebase Messaging
// Future<void> _backgroundMessageHandler(RemoteMessage message) async {
//   if (kDebugMode) {
//     log('Background Notification: ${message.notification?.title}');
//   }
// }

//* Firebase Messaging background handler
// @pragma('vm:entry-point')
// Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
// }

//! Start app initialization function
dynamic initialization() async {
  WidgetsFlutterBinding.ensureInitialized();
  // => Initialize Box
  await Hive.initFlutter();

  ///****************************************************************** */
  //! ✅ Register Adapters (Current, Hourly, Daily Weather) Hive adapters
  Hive
    ..registerAdapter(WeatherDailyAdapter())
    ..registerAdapter(OpenMeteoHourlyResponseHiveAdapter())
    ..registerAdapter(WeatherHourlyAdapter())
    ..registerAdapter(WeatherDataModelAdapter())
    ..registerAdapter(WeatherDailyForecastHiveModelAdapter());
  //! ✅ Hive Created (Current, Hourly, Daily Weather) Open Box
  await Hive.openBox<WeatherDataModel>(openCurrentWeatherBox);
  await Hive.openBox<OpenMeteoHourlyResponseHive>(openHourlyWeatherBox);
  await Hive.openBox<WeatherDailyForecastHiveModel>(openDailyWeatherBox);

  ///****************************************************************** */

  await WakelockPlus.enable();
  //! Setup Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // Todo Firebase message background control.
  // FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);

  //! Pass all uncaught "fatal" errors from the framework to Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  //! Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  //! Start App Register DI
  await DependenceManager.init();
  //! Setup Secret Key Environment
  await dotenv.load(fileName: dotEnvPath);
  if (kDebugMode) log('DotENV:  ${dotenv.env}');

  // FirebaseMessaging.onBackgroundMessage(_backgroundMessageHandler);
}
