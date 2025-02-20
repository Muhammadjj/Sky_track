part of 'weather_bloc.dart';

//* Base class for all Weather events
abstract class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object> get props => [];
}

//* Event to cache first timer
class CacheFirstTimerEvent extends WeatherEvent {}

//* Event to check if user is first timer
class CheckIfUserIsFirstTimerEvent extends WeatherEvent {}
