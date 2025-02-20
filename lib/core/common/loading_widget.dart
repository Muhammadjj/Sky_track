part of 'common.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Center(
      child: <Widget>[
        Lottie.asset(AppLottie.fetchLocation, height: context.height * 0.2),
        AutoSizeText(
          'Loading...',
          overflow: TextOverflow.ellipsis,
          style: AppTypography.bold14(),
        ),
      ].addColumn(
        mainAxisAlignment: MainAxisAlignment.center,
      ),
    );
  }
}
