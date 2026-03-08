import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:world_weather/core/common/common.dart';
import 'package:world_weather/feature/Home/Cubit/home_cubit.dart';
import 'package:world_weather/feature/Home/Screen/Widgets/widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) async {
        // if (state is HomeSuccessState) {
        //   await BlocProvider.of<HomeCubit>(context).isDay;
        // }
      },
      builder: (context, state) {
        if (state is HomeLoadingState) {
          return const LoadingWidget();
        } else if (state is HomeSuccessState) {
          return HomeWidget(weather: state.weather);
        } else if (state is HomeErrorState) {
          return FailureWidget(
            text: state.error,
          );
        } else {
          return const Center(
            child: Text(
              'Current Weather try again later or check your internet connection',
            ),
          );
        }
      },
    );
  }
}
