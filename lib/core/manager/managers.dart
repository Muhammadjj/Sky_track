import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:world_weather/feature/Home/Data/repo/home_repo.dart';
import 'package:world_weather/feature/Home/Data/repo/home_repo_impl.dart';
import 'package:world_weather/feature/Hourly_forecast/data/repo/hours_forecast_repo.dart';
import 'package:world_weather/feature/Hourly_forecast/data/repo/hours_forecast_repo_impl.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Data/Repositiry/on_boarding_repo.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Data/dataSource/on_boarding_local_datasource.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Domain/Repo/cache.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Domain/usecase/cache_first_time.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Domain/usecase/cache_if_user_exist_or_not.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Presentation/bloc/weather_bloc.dart';
import 'package:world_weather/feature/daily_forCast/data/repo/daily_forCast_repo.dart';
import 'package:world_weather/feature/daily_forCast/data/repo/daily_forCast_repo_impl.dart';
// import 'package:world_weather/feature/daily_forcast/data/repo/daily_forcast_repo_impl.dart';
part 'dependency_manager.dart';
