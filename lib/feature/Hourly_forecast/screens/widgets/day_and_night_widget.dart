part of 'widgets.dart';

class DayAndNight extends StatelessWidget {
  const DayAndNight({
    required this.sunset,
    required this.sunrise,
    super.key,
  });
  final String sunset;
  final String sunrise;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: 16.horizontalInsets,
      padding: 16.allInsets,
      decoration: AppDecoration.container(context),
      width: AppDimensions.width,
      height: 200.h,
      child: <Widget>[
        Expanded(
          child: <Widget>[
            Text('Sunrise', style: AppTypography.bold18()),
            SizedBox(height: 5.h),
            Text(sunrise),
            SizedBox(height: 5.h),
            Expanded(
              child: Image.asset(AppImages.daySun, fit: BoxFit.cover),
            ),
          ].addColumn(
            mainAxisAlignment: MainAxisAlignment.center,
          ),
        ),
        Expanded(
          child: <Widget>[
            Text('Sunset', style: AppTypography.bold18()),
            SizedBox(height: 5.h),
            Text(sunset),
            SizedBox(height: 5.h),
            Expanded(
              child: Image.asset(AppImages.nightMoon, fit: BoxFit.cover),
            ),
          ].addColumn(),
        ),
      ].addRow(),
    );
  }
}
