import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:world_weather/core/manager/managers.dart';
import 'package:world_weather/export/export.dart';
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
Future<void> _backgroundMessageHandler(RemoteMessage message) async {
  log('Background Notification: ${message.notification?.title}');
}

//* Firebase background handler
@pragma('vm:entry-point')
Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

//! Start app initialization function
dynamic initialization() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WakelockPlus.enable();
  //! Setup Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);

  //! Start App Register DI
  await DependenceManager.init();
  //! Setup Secret Key Environment
  await dotenv.load(fileName: 'assets/dotenv/.env');
  log('DotENV:  ${dotenv.env}');

  FirebaseMessaging.onBackgroundMessage(_backgroundMessageHandler);

  // await Workmanager().initialize(callbackDispatcher, isInDebugMode: true);
  // await Workmanager().registerPeriodicTask(
  //   'weatherUpdate',
  //   'fetchAndUpdateWeather',
  //   frequency: const Duration(minutes: 15),
  // );
}
