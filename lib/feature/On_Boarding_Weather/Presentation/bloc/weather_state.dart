part of 'weather_bloc.dart';

//! Base class for all Weather states
sealed class WeatherState extends Equatable {
  const WeatherState();

  @override
  List<Object> get props => [];
}

//! Initial state
final class WeatherInitial extends WeatherState {}

//! State when caching first timer
class CachingFirstTimer extends WeatherState {}

//! State when checking if user is first timer
class CheckingIfUserIsFirstTimer extends WeatherState {}

//! State when user is cached
class UserCached extends WeatherState {}

//! State representing weather status
class WeatherStatus extends WeatherState {
  const WeatherStatus({required this.isFirstTimer});
  final bool isFirstTimer;
  @override
  List<Object> get props => [isFirstTimer];
}

//! State when there is an error
class WeatherError extends WeatherState {
  const WeatherError({required this.message});
  final String message;
  @override
  List<Object> get props => [message];
}
