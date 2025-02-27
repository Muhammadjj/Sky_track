part of 'hours_model.dart';

class ForecastInfoModel {
  ForecastInfoModel({
    required this.title,
    required this.image,
    required this.content,
    required this.prefix,
  });
  final String title;
  final String image;
  final String content;
  final String prefix;
}

List<ForecastInfoModel> getForecastInfo({
  required String uvIndex,
  required String humidity,
  required String wind,
}) {
  final forecastInfoList = <ForecastInfoModel>[
    ForecastInfoModel(
      title: 'UV index',
      image: AppImages.sunSvg,
      content: uvIndex,
      prefix: '°',
    ),
    ForecastInfoModel(
      title: 'Humidity',
      image: AppImages.humiditySvg,
      content: humidity,
      prefix: '%',
    ),
    ForecastInfoModel(
      title: 'Wind',
      image: AppImages.windSvg,
      content: wind,
      prefix: 'km/h',
    ),
  ];
  return forecastInfoList;
}
