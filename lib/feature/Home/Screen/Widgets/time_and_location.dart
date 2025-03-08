// ignore_for_file: document_ignores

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
            final connectivityService = Provider.of<ConnectivityService>(
              context,
              listen: false,
            );
            await connectivityService.checkConnectivity();
            final isInternetWorking =
                await connectivityService.isInternetWorking();
            if (isInternetWorking && context.mounted) {
              await NavigationHelper.push(
                MaterialPageRoute<dynamic>(
                  builder: (context) => const CustomGoogleMap(),
                ),
              );
            } else {
              if (context.mounted) {
                // ignore: inference_failure_on_function_invocation
                await showDialog(
                  context: context,
                  builder: (context) {
                    return const CustomAlertDialog(
                      title: '',
                      content: '',
                      buttonText: '',
                      imagePath: AppImages.noInternetImage,
                    );
                  },
                );
              }
            }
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
