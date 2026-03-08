import 'package:world_weather/app/app.dart';
import 'package:world_weather/core/helper/function.dart';
import 'package:world_weather/export/export.dart';

void main() async {
  /// [initialization] contains initialization for
  /// 1 - [WidgetsFlutterBinding]
  /// 2 - [Firebase Setup]
  /// 3 - [SECRET KEY Setup]
  /// 4 - [Register DI Setup]
  /// 5 - [SharePreference]
  await initialization();
  runApp(const WeatherApp());
}
