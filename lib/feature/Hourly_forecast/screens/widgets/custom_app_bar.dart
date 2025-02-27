part of 'widgets.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    required this.daily,
    required this.temperature,
    super.key,
  });

  final Daily daily;
  final num temperature;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          HomeCubit(repository: DependenceManager.get<HomeRepository>())
            ..fetchWeatherLocation(),
      child: <Widget>[
        Expanded(
          child: <Widget>[
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: TemperatureText(temperature: temperature.toString()),
              ),
            ),
            AutoSizeText(
              LocationModel.instance.city!,
              style: AppTypography.bold24(),
              textAlign: TextAlign.center,
            ),
            AutoSizeText(
              LocationModel.instance.country!,
              style: AppTypography.thin14(),
              textAlign: TextAlign.center,
            ),
          ].addColumn(),
        ),
        Expanded(
          child: <Widget>[
            Expanded(
              child: WeatherImage(
                image: context.read<HomeCubit>().theme?.image ??
                    AppImages.dayClouds,
                begin: -10,
                end: 10,
                isCenter: false,
              ),
            ),
            SizedBox(height: 16.h),
            AutoSizeText(
              '${daily.temperatureMin}° ~ ${daily.temperatureMax}°',
            ),
            AutoSizeText(
              'feels like ${daily.apparentTemperature}°',
            ),
          ].addColumn(),
        ),
      ]
          .addRow(
            crossAxisAlignment: CrossAxisAlignment.start,
          )
          .paddingAll(
            16.allInsets.horizontal,
          ),
    );
  }
}
