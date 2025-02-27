import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:world_weather/app/Bloc/bloc.dart';

import 'package:world_weather/core/animations/play_lottie.dart';
import 'package:world_weather/core/common/common.dart';
import 'package:world_weather/core/extension/extension.dart';
import 'package:world_weather/core/utils/utils.dart';

class PermissionDeniedWidget extends StatelessWidget {
  const PermissionDeniedWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: PrimaryButton(
        onTap: () => context.read<LocationBloc>().add(RetryPermissionEvent()),
        isBorder: true,
        color: AppColors.white,
        text: 'Location Permission',
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Center(
        child: <Widget>[
          const PlayLottie(
            lottie: AppLottie.locationNotFound,
            isPlayBackAndForward: true,
          ),
          AutoSizeText(
            "The app requires access to your location in order to provide accurate weather information.\n Please enable location services to enjoy the app's full functionality.",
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
