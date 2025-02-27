part of 'widget.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget({
    required this.weather,
    super.key,
  });
  final WeatherData weather;

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  final notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    notificationService
      ..requestNotificationPermission()
      ..getDeviceToken()
      ..firebaseInit(context: context)
      ..setupInteractMessage(context: context);

    FcmService.firebaseInit();
  }

  @override
  Widget build(BuildContext context) {
    return <Widget>[
      Expanded(
        child: TimeAndLocation(
          date: widget.weather.date,
          cityName: '${LocationModel.instance.city} 🌆',
        ),
      ),
      Expanded(
        flex: 2,
        child: WeatherImage(
          image: widget.weather.theme.image,
        ),
      ),
      Expanded(
        flex: 2,
        child: WeatherStatus(
          temperature: widget.weather.temperature.toString(),
          weatherState: widget.weather.weatherState.name,
          textColor: widget.weather.theme.textColor,
        ),
      ),
    ]
        .addColumn(
          crossAxisAlignment: CrossAxisAlignment.start,
        )
        .paddingHorizontal(24.w);
  }
}
