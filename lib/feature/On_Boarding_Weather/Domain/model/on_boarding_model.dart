// ignore_for_file: flutter_style_todos

import 'package:world_weather/core/utils/utils.dart';
import 'package:world_weather/export/export.dart';

class PageContent {
  PageContent({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.bgColor,
  });

  //Todo=>  Named Constructor for Current Weather
  PageContent.current()
      : this(
          image: AppImages.cloud_weather,
          title: 'Live Weather Updates',
          subtitle: 'Stay updated with real-time weather conditions.',
          bgColor: AppColors.kBlue,
        );

  //Todo=>  Named Constructor for Hourly Weather
  PageContent.hourly()
      : this(
          image: AppImages.sunny_weather,
          title: 'Hourly & Daily Forecast',
          subtitle: 'Plan your day with accurate forecasts.',
          bgColor: AppColors.kBlueGray50,
        );

  //Todo=>  Named Constructor for Daily Weather
  PageContent.daily()
      : this(
          image: AppImages.day_weather,
          title: 'Severe Weather Alerts',
          subtitle: 'Get notified about storms and rain alerts.',
          bgColor: AppColors.kBlueColor,
        );
  //! Data Member.
  final String image;
  final String title;
  final String subtitle;
  final Color bgColor;
}
