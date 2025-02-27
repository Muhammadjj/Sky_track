import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:world_weather/app/Bloc/bloc.dart';
import 'package:world_weather/core/animations/play_lottie.dart';
import 'package:world_weather/core/common/common.dart';
import 'package:world_weather/core/extension/extension.dart';
import 'package:world_weather/core/utils/utils.dart';
import 'package:world_weather/export/export.dart';

class LocationServiceDisabledWidget extends StatelessWidget {
  const LocationServiceDisabledWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: PrimaryButton(
        onTap: () =>
            context.read<LocationBloc>().add(EnableLocationServiceEvent()),
        isBorder: true,
        color: AppColors.white,
        text: 'Enable Location',
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Center(
        child: <Widget>[
          const PlayLottie(
            lottie: AppLottie.locationService,
            isPlayBackAndForward: true,
          ),
          AutoSizeText(
            'Hey! 🌦️ Boost your weather app experience—enable location services for hyper-local forecasts! 🌍📱',
            textAlign: TextAlign.center,
            style: AppTypography.medium14(),
          ),
        ]
            .addColumn(
              mainAxisAlignment: MainAxisAlignment.center,
            )
            .paddingAll(16),
      ),
    );
  }
}
