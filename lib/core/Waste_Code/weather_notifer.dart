// import 'dart:convert';

// import 'package:firebase_database/firebase_database.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';

// import 'package:http/http.dart' as http;
// import 'package:world_weather/core/helper/firebase_access_token.dart';
// import 'package:world_weather/core/network/network.dart';

// class WeatherNotifier {
//   final FirebaseMessaging messaging = FirebaseMessaging.instance;
//   final DatabaseReference weatherRef =
//       FirebaseDatabase.instance.ref('weather_data/current_weather');

//   Future<void> startListening() async {
//     try {
//       weatherRef.onValue.listen((event) async {
//         if (event.snapshot.value != null) {
//           final data = event.snapshot.value! as Map;
//           final newTemp = data['temperature_2m'];

//           //! Notification Send Karna
//           await sendPushNotification(newTemp as double);
//         }
//       });
//     } on Exception catch (error) {
//       ErrorHandler.handle(error).failure!;
//     }
//   }

//   Future<void> sendPushNotification(double temperature) async {
//     try {
//       final token = await FirebaseMessaging.instance.getToken();
//       const url = 'https://fcm.googleapis.com/fcm/send';
//       final serverKey = await FirebaseAccessToken.getToken();
//       final body = {
//         'to': token,
//         'notification': {
//           'title': 'Weather Alert!',
//           'body': 'Current Temperature Updated: $temperature°C',
//         },
//       };

//       await http.post(
//         Uri.parse(url),
//         headers: {
//           'Content-Type': 'application/json',
//           'Authorization': 'key=$serverKey',
//         },
//         body: jsonEncode(body),
//       );
//     } on Exception catch (error) {
//       ErrorHandler.handle(error).failure!;
//     }
//   }
// }
