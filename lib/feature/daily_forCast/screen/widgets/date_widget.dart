part of 'widgets.dart';

class DataWidget extends StatelessWidget {
  const DataWidget({
    required this.apparentTemperature,
    required this.icon,
    super.key,
  });

  final String apparentTemperature;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          icon,
          width: AppDimensions.width * 0.07,
          fit: BoxFit.cover,
        ),
        const SizedBox(width: 5),
        Text(
          apparentTemperature,
          style: AppTypography.medium12(),
        ),
      ],
    );
  }
}
