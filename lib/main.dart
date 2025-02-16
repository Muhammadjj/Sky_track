import 'package:world_weather/app/app.dart';
import 'package:world_weather/core/helper/function.dart';
import 'package:world_weather/export/export.dart';

void main() {
  /// [initialization] contains initialization for
  /// 1 - [WidgetsFlutterBinding]
  /// 2 - [Firebase Setup]
  /// 3 - [SECRET KEY Setup]
  /// 4 - [Register DI Setup]
  initialization();
  runApp(const WeatherApp());
}

// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:world_weather/core/helper/firebase_access_token.dart';
// import 'package:world_weather/core/utils/utils.dart';

// void main() {
//   /// [initialization] contains initialization for
//   /// 1 - [WidgetsFlutterBinding]
//   // initialization();
//   runApp(const HomeScreen());
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final firebaseAccessToken = FirebaseAccessToken();

//     return MaterialApp(
//       title: 'Clima',
//       theme: AppThemes.light,
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(title: const Text('FCM Token Example')),
//         floatingActionButton: FloatingActionButton(
//           onPressed: () async {
//             final token = await firebaseAccessToken.getToken();
//             log('🔑 My Firebase Token: $token');
//           },
//           child: const Icon(Icons.cloud),
//         ),
//       ),
//     );
//   }
// }
