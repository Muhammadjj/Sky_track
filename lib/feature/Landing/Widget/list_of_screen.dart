import 'package:world_weather/export/export.dart';
import 'package:world_weather/feature/Home/Screen/home_screen.dart';
import 'package:world_weather/feature/Hourly_forecast/screens/hourly_forecast_screen.dart';
import 'package:world_weather/feature/daily_forCast/screen/daily_forCast_screen.dart';

class ListOfBottomScreen {
  static List<Widget> get screenList => <Widget>[
        const HomeScreen(),
        const HourlyForecastScreen(),
        const DailyForecastScreen(),
      ];
}
