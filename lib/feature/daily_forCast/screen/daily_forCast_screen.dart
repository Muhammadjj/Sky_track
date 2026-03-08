import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:world_weather/core/common/common.dart';
import 'package:world_weather/export/export.dart';
import 'package:world_weather/feature/daily_forCast/cubit/daily_for_cast_cubit.dart';
import 'package:world_weather/feature/daily_forCast/screen/widgets/widgets.dart';

class DailyForecastScreen extends StatelessWidget {
  const DailyForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DailyForCastCubit, DailyForCastState>(
      builder: (context, state) {
        if (state is DailyForCastInitial) {
          return const LoadingWidget();
        } else if (state is DailyForecastSuccess) {
          return DailyForecastWidget(weatherModel: state.dailyWeather);
        } else if (state is DailyForecastFailure) {
          return FailureWidget(text: state.message);
        }
        return const Center(
          child: Text('Daily ForCast! Do,nt fetch Data '),
        );
      },
    );
  }
}
