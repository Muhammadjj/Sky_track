import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:world_weather/core/utils/utils.dart';
import 'package:world_weather/export/export.dart';
import 'package:world_weather/feature/Home/Cubit/home_cubit.dart';
import 'package:world_weather/feature/Hourly_forecast/cubit/hour_forecast_cubit.dart';
import 'package:world_weather/feature/Landing/Bloc/navigation_bloc.dart';
import 'package:world_weather/feature/Landing/Widget/bottom_nav_bar_list.dart';
import 'package:world_weather/feature/Landing/Widget/list_of_screen.dart';
import 'package:world_weather/feature/daily_forCast/cubit/daily_for_cast_cubit.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  // ! Scroll Controller
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBloc, NavigationState>(
      builder: (context, state) {
        return LayoutBuilder(
          builder: (context, constraints) {
            return Scaffold(
              extendBody: true,
              bottomNavigationBar: BottomNavigationBar(
                items: BottomBarItems.bottomNavItems,
                elevation: 0,
                backgroundColor: AppColors.kTransparent,
                onTap: (index) {
                  BlocProvider.of<NavigationBloc>(context)
                      .add(TabIndexEvent(tabIndex: index));
                },
                currentIndex: state.tabIndex,
              ),
              body: RefreshIndicator(
                onRefresh: refreshData,
                color: AppColors.clear,
                backgroundColor: AppColors.wind,
                child: SafeArea(
                  child: CustomScrollView(
                    controller: _scrollController,
                    slivers: [
                      SliverFillRemaining(
                        child: RefreshIndicator(
                          onRefresh: refreshData,
                          color: AppColors.clear,
                          backgroundColor: AppColors.wind,
                          child: ListOfBottomScreen.screenList
                              .elementAt(state.tabIndex),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> refreshData() async {
    if (!mounted) return;
    await BlocProvider.of<HomeCubit>(context).fetchWeatherLocation();
    if (!mounted) return;
    await BlocProvider.of<HourlyForecastCubit>(context).getWeatherData();
    if (!mounted) return;
    await BlocProvider.of<DailyForCastCubit>(context).fetchDailyData();
  }
}
