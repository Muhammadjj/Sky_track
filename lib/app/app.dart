import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:world_weather/app/Bloc/Location_Bloc/location_bloc.dart';
import 'package:world_weather/app/widgets/location_service_disabled.dart';
import 'package:world_weather/app/widgets/permission_denied_widget.dart';
import 'package:world_weather/app/widgets/waiting_permission_widget.dart';
import 'package:world_weather/core/connectivity_checker/connectivity_checker.dart';
import 'package:world_weather/core/extension/extension.dart';
import 'package:world_weather/core/manager/managers.dart';
import 'package:world_weather/core/navigation/navigation.dart';
import 'package:world_weather/core/utils/utils.dart';
import 'package:world_weather/export/export.dart';
import 'package:world_weather/feature/Home/Cubit/home_cubit.dart';
import 'package:world_weather/feature/Home/Data/repo/home_repo.dart';
import 'package:world_weather/feature/Hourly_forecast/cubit/hour_forecast_cubit.dart';
import 'package:world_weather/feature/Hourly_forecast/data/repo/hours_forecast_repo.dart';
import 'package:world_weather/feature/Landing/Bloc/navigation_bloc.dart';
import 'package:world_weather/feature/Landing/Screens/landing.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Data/dataSource/on_boarding_local_datasource.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Presentation/Screen/OnBoarding_Screen/weather_onboarding.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Presentation/bloc/weather_bloc.dart';
import 'package:world_weather/feature/daily_forCast/cubit/daily_for_cast_cubit.dart';
import 'package:world_weather/feature/daily_forCast/data/repo/daily_forCast_repo.dart';

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  @override
  void initState() {
    // FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    //   if (kDebugMode) {
    //     log('Foreground Notification: ${message.notification?.title}');
    //   }
    // });v;'

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final prefs = DependenceManager.get<SharedPreferences>();
    if (kDebugMode) log('Starting Apps: ${prefs.getBool(kFirstTimerKey)}');
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ConnectivityService()),
        BlocProvider(
          create: (context) => LocationBloc()..add(GetLocationEvent()),
        ),
        BlocProvider(create: (context) => NavigationBloc()),
        BlocProvider(
          create: (context) =>
              HomeCubit(repository: DependenceManager.get<HomeRepository>())
                ..fetchWeatherLocation(),
        ),
        BlocProvider(
          create: (context) => HourlyForecastCubit(
            repository: DependenceManager.get<HoursForecastRepo>(),
          )..getWeatherData(),
        ),
        BlocProvider(
          create: (context) => DailyForCastCubit(
            repository: DependenceManager.get<DailyForeCastRepository>(),
          )..fetchDailyData(),
        ),
        BlocProvider(
          create: (context) => DependenceManager.get<WeatherBloc>(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: Size(context.width, context.height),
        minTextAdapt: true,
        builder: (context, child) {
          return MaterialApp(
            title: 'Weather Cycle',
            theme: AppThemes.light,
            debugShowCheckedModeBanner: false,
            navigatorKey: NavigationHelper.navigatorKey,
            onGenerateRoute: NavigationHelper.generateRoute,
            // initialRoute: AppRoute.onBoarding,
            navigatorObservers: [NavigationHelper.routeObserver],
            home: prefs.getBool(kFirstTimerKey) == true
                ? BlocBuilder<LocationBloc, LocationState>(
                    builder: (context, state) {
                      if (state is AskForLocationPermissionState) {
                        return const WaitingPermissionWidget();
                      } else if (state is LocationPermissionDeniedState) {
                        return const PermissionDeniedWidget();
                      } else if (state is LocationServiceDisabledState) {
                        return const LocationServiceDisabledWidget();
                      } else if (state is FetchCurrentLocationState) {
                        return const LandingScreen();
                      } else {
                        return const Scaffold(
                          body: Center(
                            child: Text('Dont worry again try 🌍'),
                          ),
                        );
                      }
                    },
                  )
                : const WeatherOnBoarding(),
          );
        },
      ),
    );
  }
}
