part of 'widget.dart';

class TimeAndLocation extends StatelessWidget {
  const TimeAndLocation({
    super.key,
    this.date,
    this.cityName,
  });
  final String? date;
  final String? cityName;
  @override
  Widget build(BuildContext context) {
    return <Widget>[
      SizedBox(height: context.height * 0.016),
      <Widget>[
        Text(
          date!,
          style: AppTypography.medium18(
            color: AppColors.secondary,
          ),
        ),
        IconButton(
          onPressed: () async {
            // await FirebaseAccessToken.getToken().then((token) {
            //   log('Server Token: $token');
            // });
            // await SendNotificationService.sendNotificationUsingApi(
            //   token:
            //       'e3JUbxJGQFOtKc-Mqau-Pp:APA91bGEnaQ4Hn6ut9RsWXX_tube4Xz8SMAc2DZLiAAzfcxqj5NnM1p2EFgBpX8r3XAoQsYLT3TXqwvcCcBM7u-M4cBfJ4_xO2kWb4F2x3_9b_ni-tiQ0do',
            //   title: LocationModel.instance.city.toString(),
            //   body: 'Weather is all day stubble',
            //   data: {
            //     'click_action': 'FLUTTER_NOTIFICATION_CLICK',
            //   },
            // );
            await NavigationHelper.push(
              MaterialPageRoute<dynamic>(
                builder: (context) => const CustomGoogleMap(),
              ),
            );
          },
          icon: Iconsax.location.toCustomIcon(),
        ),
      ].addRow(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
      ),
      Expanded(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: AutoSizeText(
            cityName!,
            style: AppTypography.bold48(color: AppColors.black),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ),
    ].addColumn(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
    );
  }
}
