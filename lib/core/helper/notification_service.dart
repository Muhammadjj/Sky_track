// // ignore_for_file: avoid_redundant_argument_values, flutter_style_todos

// import 'dart:developer';
// import 'dart:io';

// import 'package:app_settings/app_settings.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';

// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:world_weather/export/export.dart';
// import 'package:world_weather/feature/Hourly_forecast/screens/hourly_forecast_screen.dart';

// class NotificationService {
//   //! initializing firebase message plugin
//   final messaging = FirebaseMessaging.instance;
//   //! initializing firebase message plugin
//   final _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

//   //! send notification request
//   Future<void> requestNotificationPermission() async {
//     final settings = await messaging.requestPermission(
//       alert: true,
//       announcement: true,
//       badge: true,
//       carPlay: true,
//       criticalAlert: true,
//       provisional: true,
//       sound: true,
//     );

//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       if (kDebugMode) {
//         log('user granted permission');
//       }
//     } else if (settings.authorizationStatus ==
//         AuthorizationStatus.provisional) {
//       if (kDebugMode) {
//         log('user granted provisional permission');
//       }
//     } else {
//       Future.delayed(Duration.zero, () async {
//         await AppSettings.openAppSettings(type: AppSettingsType.notification);
//       });
//       // appsetting.AppSettings.openNotificationSettings();
//       if (kDebugMode) {
//         log('user denied permission');
//       }
//     }
//   }

//   //! Get User Device Token
//   Future<String?> getDeviceToken() async {
//     // final settings = await messaging.requestPermission(
//     //   alert: true,
//     //   badge: true,
//     //   sound: true,
//     // );

//     final token = await messaging.getToken();
//     if (kDebugMode) {
//       log('device token: $token');
//     }
//     return token;
//   }

//   Future<void> firebaseInit({
//     required BuildContext context,
//   }) async {
//     FirebaseMessaging.onMessage.listen((message) {
//       final notification = message.notification;
//       final android = message.notification!.android;

//       if (kDebugMode) {
//         log('notifications title: ${notification!.title}');
//         log('notifications body: ${notification.body}');
//         log('count: ${android!.count}');
//         log('data: ${message.data}');
//       }

//       if (Platform.isIOS) {
//         forGroundMessage();
//       }

//       if (Platform.isAndroid) {
//         if (context.mounted) {
//           initLocalNotifications(context: context, message: message);
//           // handleMessage(context, message);
//           showNotification(message: message);
//         }
//       }
//     });
//   }

//   //! function to initialize flutter local notification plugin to show notifications for android when app is active
//   Future<void> initLocalNotifications({
//     required BuildContext context,
//     required RemoteMessage message,
//   }) async {
//     //Todo=> android Settings
//     const androidInitializationSettings =
//         AndroidInitializationSettings('@mipmap/ic_launcher');
//     //Todo=> ios Settings
//     const iosInitializationSettings = DarwinInitializationSettings();

//     const initializationSetting = InitializationSettings(
//       android: androidInitializationSettings,
//       iOS: iosInitializationSettings,
//     );

//     await _flutterLocalNotificationsPlugin.initialize(
//       initializationSetting,
//       onDidReceiveNotificationResponse: (payload) {
//         //Todo=> Handle interaction when app is active for android
//         handleMessage(context, message);
//       },
//     );
//   }

//   //! Handle tap on notification when app is in background or terminated
//   Future<void> setupInteractMessage({required BuildContext context}) async {
//     //Todo => When app ins background
//     FirebaseMessaging.onMessageOpenedApp.listen((event) {
//       if (context.mounted) {
//         handleMessage(context, event);
//       }
//     });

//     //Todo=> Handle terminated state
//     await FirebaseMessaging.instance.getInitialMessage().then((message) {
//       if (message != null && message.data.isNotEmpty) {
//         if (context.mounted) {
//           handleMessage(context, message);
//         }
//       }
//     });
//   }

//   //! function to show visible notification when app is active
//   Future<void> showNotification({required RemoteMessage message}) async {
//     final channel = AndroidNotificationChannel(
//       message.notification!.android!.channelId.toString(),
//       message.notification!.android!.channelId.toString(),
//       importance: Importance.max,
//       showBadge: true,
//       playSound: true,
//       // sound: const RawResourceAndroidNotificationSound('jetsons_doorbell'),
//     );
//     // Todo=> Android Notification Details
//     final androidNotificationDetails = AndroidNotificationDetails(
//       channel.id,
//       channel.name,
//       channelDescription: 'your channel description',
//       importance: Importance.high,
//       priority: Priority.high,
//       playSound: true,
//       ticker: 'ticker',
//       sound: channel.sound,

//       //     sound: RawResourceAndroidNotificationSound('jetsons_doorbell')
//       //  icon: largeIconPath
//     );

//     //Todo => Ios Settings
//     const darwinNotificationDetails = DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//     );

//     //  Todo => Merge Settings Android and Ios
//     final notificationDetails = NotificationDetails(
//       android: androidNotificationDetails,
//       iOS: darwinNotificationDetails,
//     );
//     //  Todo=> Show User Screen Notification
//     Future.delayed(Duration.zero, () {
//       _flutterLocalNotificationsPlugin.show(
//         0,
//         message.notification!.title.toString(),
//         message.notification!.body.toString(),
//         notificationDetails,
//         payload: 'my_data',
//       );
//     });
//   }

//   Future<void> handleMessage(
//     BuildContext context,
//     RemoteMessage message,
//   ) async {
//     log('Navigating to appointments screen. Hit here to handle the message. Message data: ${message.data}');

//     await Navigator.push(
//       context,
//       MaterialPageRoute<dynamic>(
//         builder: (context) => const HourlyForecastScreen(),
//       ),
//     );
//   }

//   //! Ios for Ground Messages handle
//   Future<void> forGroundMessage() async {
//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//   }
// }
