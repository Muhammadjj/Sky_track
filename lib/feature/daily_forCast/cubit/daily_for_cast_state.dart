part of 'daily_for_cast_cubit.dart';

@immutable
abstract class DailyForCastState extends Equatable {
  const DailyForCastState();

  @override
  List<Object> get props => [];
}

final class DailyForCastInitial extends DailyForCastState {}

class DailyForecastSuccess extends DailyForCastState {
  const DailyForecastSuccess({required this.dailyWeather});
  final DailyWeatherModel dailyWeather;
}

class DailyForecastFailure extends DailyForCastState {
  const DailyForecastFailure(this.message);
  final String message;
}
