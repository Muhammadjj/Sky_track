// ignore_for_file: avoid_field_initializers_in_const_classes

part of 'home_cubit.dart';

@immutable
abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {
  final String lottie = AppLottie.loadingWeather;
  final String text = 'Loading...';
}

class HomeSuccessState extends HomeState {
  const HomeSuccessState({required this.weather});
  final WeatherData weather;

  @override
  List<Object> get props => [weather];
}

class HomeErrorState extends HomeState {
  const HomeErrorState({required this.error});
  final String lottie = AppLottie.failure;
  final String error;
}
