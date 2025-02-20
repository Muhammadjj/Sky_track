import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Domain/usecase/cache_first_time.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Domain/usecase/cache_if_user_exist_or_not.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc({
    required this.cacheFirstTimer,
    required this.checkIfUserIsFirstTimer,
  }) : super(WeatherInitial()) {
    on<CacheFirstTimerEvent>(_onCacheFirstTimer);
    on<CheckIfUserIsFirstTimerEvent>(_onCheckIfUserIsFirstTimer);
  }

  final CacheFirstTime cacheFirstTimer;
  final CacheIfUserExistOrNot checkIfUserIsFirstTimer;

  // ! cache first time.
  Future<void> _onCacheFirstTimer(
    CacheFirstTimerEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(CachingFirstTimer());
    final result = await cacheFirstTimer();
    result.fold(
      (failure) => emit(WeatherError(message: failure.message)),
      (_) => emit(UserCached()),
    );
  }

  // ! cache if user Exist OR Not.
  Future<void> _onCheckIfUserIsFirstTimer(
    CheckIfUserIsFirstTimerEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(CheckingIfUserIsFirstTimer());
    final result = await checkIfUserIsFirstTimer();
    result.fold(
      (error) => emit(WeatherError(message: error.message)),
      (status) => emit(WeatherStatus(isFirstTimer: status)),
    );
  }
}
