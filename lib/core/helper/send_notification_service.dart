// // ignore_for_file: flutter_style_todos

// import 'dart:convert';
// import 'dart:developer';
// import 'package:flutter/foundation.dart';
// import 'package:http/http.dart' as http;
// import 'package:world_weather/core/helper/firebase_access_token.dart';
// import 'package:world_weather/core/network/network.dart';

// class SendNotificationService {
//   //Todo =>  ... implementation ...
//   static Future<void> sendNotificationUsingApi({
//     required String token,
//     required String title,
//     required String body,
//     required Map<String, dynamic> data,
//   }) async {
//     try {
//       const base_URL =
//           'https://fcm.googleapis.com/v1/projects/sky-track-df946/messages:send';
//       final serverKey = await FirebaseAccessToken.getToken();
//       if (kDebugMode) log('notification server key => $serverKey');

//       final header = {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $serverKey',
//       };

//       final message = {
//         'message': {
//           'token': token,
//           'notification': {
//             'body': body,
//             'title': title,
//           },
//           'data': data,
//         },
//       };

//       final response = await http.post(
//         Uri.parse(base_URL),
//         headers: header,
//         body: jsonEncode(message),
//       );

//       if (response.statusCode == ResponseCode.SUCCESS) {
//         if (kDebugMode) log('Notification Send Successfully!');
//       } else {
//         if (kDebugMode) log('Notification not send!');
//       }
//     } on Exception catch (error) {
//       ErrorHandler.handle(error).failure;
//     }
//   }
// }
