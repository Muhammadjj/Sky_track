// import 'dart:convert';
// import 'dart:developer';

// import 'package:firebase_database/firebase_database.dart';
// import 'package:http/http.dart' as http;
// import 'package:world_weather/core/helper/location_helper.dart';

// class WeatherService {
//   final String apiUrl =
//       'https://api.open-meteo.com/v1/forecast?latitude=${LocationModel.instance.position!.latitude}&longitude=${LocationModel.instance.position!.longitude}&current_weather=true';

//   Future<void> fetchAndUpdateWeather() async {
//     try {
//       final response = await http.get(Uri.parse(apiUrl));
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         final currentTemp = data['current_weather']['temperature_2m'];

//         //! Firebase Realtime Database update karna
//         final ref =
//             FirebaseDatabase.instance.ref('weather_data/current_weather');
//         await ref.set({'temperature_2m': currentTemp});

//         log('Weather Updated: $currentTemp°C');
//       }
//     } on Exception catch (e) {
//       log('Error fetching weather: $e');
//     }
//   }
// }
