import 'package:world_weather/core/animations/play_lottie.dart';
import 'package:world_weather/core/extension/extension.dart';
import 'package:world_weather/core/utils/utils.dart';
import 'package:world_weather/export/export.dart';

class WaitingPermissionWidget extends StatelessWidget {
  const WaitingPermissionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: <Widget>[
          const PlayLottie(
            lottie: AppLottie.loadingWeather,
          ),
          AutoSizeText(
            'Looking for your location',
            style: AppTypography.bold14(),
          ),
        ].addColumn(
          mainAxisAlignment: MainAxisAlignment.center,
        ),
      ),
    );
  }
}
