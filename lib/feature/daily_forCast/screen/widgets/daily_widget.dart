part of 'widgets.dart';

class DailyWidget extends StatelessWidget {
  const DailyWidget({
    required this.weatherModel,
    required this.index,
    super.key,
  });
  final DailyWeatherModel weatherModel;
  final int index;

  @override
  Widget build(BuildContext context) {
    //! Get the temperature for the current index
    final temperature = weatherModel.temperature[index]!.toDouble();

    return Container(
      height: 150.h,
      padding: 8.allInsets,
      decoration: BoxDecoration(
        gradient: temperature.getTemperatureGradient(),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Display the formatted date
                Text(
                  '${DateHelper.formattedDate(inputDate: weatherModel.time[index]!, format: 'EEEE')} • ${DateHelper.formattedDate(inputDate: weatherModel.time[index]!, format: 'MM-dd')}',
                  style: AppTypography.medium18(),
                ),
                Expanded(
                  child: Row(
                    children: [
                      // Display the weather animation
                      Expanded(child: Lottie.asset(weatherModel.image[index]!)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: TemperatureText(
                                  temperature:
                                      '${weatherModel.temperature[index]}',
                                ),
                              ),
                            ),
                            // Display the apparent temperature
                            Text(
                              'feels like ${weatherModel.apparentTemperature[index]}',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Display wind speed
              DataWidget(
                apparentTemperature:
                    '${weatherModel.windSpeed10mMax[index]}km/h',
                icon: AppImages.windSvg,
              ),
              // Display snowfall percentage
              DataWidget(
                apparentTemperature: '${weatherModel.snowfallSum[index]}%',
                icon: AppImages.snowSvg,
              ),
              // Display rain percentage
              DataWidget(
                apparentTemperature: '${weatherModel.rainSum[index]}%',
                icon: AppImages.rainSvg,
              ),
              // Display temperature
              DataWidget(
                apparentTemperature: '${weatherModel.rainSum[index]}°',
                icon: AppImages.sunnySvg,
              ),
            ],
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }
}
