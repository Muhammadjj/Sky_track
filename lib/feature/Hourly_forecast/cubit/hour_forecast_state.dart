part of 'hour_forecast_cubit.dart';

abstract class DetailedForecastState extends Equatable {
  const DetailedForecastState();

  @override
  List<Object> get props => [];
}

class DetailedForecastInitial extends DetailedForecastState {}

// ! Success State
class DetailsForecastSuccess extends DetailedForecastState {
  const DetailsForecastSuccess({
    required this.dailyForecast,
    required this.hourlyForecast,
    required this.article,
  });
  final Daily dailyForecast;
  final WeatherHourly hourlyForecast;
  final WeatherNewsModel article;

  @override
  List<Object> get props => [
        dailyForecast,
        hourlyForecast,
      ];
}

class HourlyForecastState extends DetailedForecastState {
  const HourlyForecastState();
}

// ! Error State
class DetailedForecastError extends DetailedForecastState {
  const DetailedForecastError({required this.errorMessage});
  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}
