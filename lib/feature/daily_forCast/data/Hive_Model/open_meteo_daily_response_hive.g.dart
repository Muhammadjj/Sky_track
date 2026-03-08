// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_meteo_daily_response_hive.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WeatherDailyForecastHiveModelAdapter
    extends TypeAdapter<WeatherDailyForecastHiveModel> {
  @override
  final int typeId = 5;

  @override
  WeatherDailyForecastHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WeatherDailyForecastHiveModel(
      time: (fields[0] as List).cast<String>(),
      weatherCode: (fields[1] as List).cast<int?>(),
      temperature2mMax: (fields[2] as List).cast<num?>(),
      temperature2mMin: (fields[3] as List).cast<num?>(),
      apparentTemperatureMax: (fields[4] as List).cast<num?>(),
      apparentTemperatureMin: (fields[5] as List).cast<num?>(),
      uvIndexMax: (fields[6] as List).cast<num?>(),
      rainSum: (fields[7] as List).cast<num?>(),
      snowfallSum: (fields[8] as List).cast<num?>(),
      windSpeed10mMax: (fields[9] as List).cast<num?>(),
    );
  }

  @override
  void write(BinaryWriter writer, WeatherDailyForecastHiveModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.time)
      ..writeByte(1)
      ..write(obj.weatherCode)
      ..writeByte(2)
      ..write(obj.temperature2mMax)
      ..writeByte(3)
      ..write(obj.temperature2mMin)
      ..writeByte(4)
      ..write(obj.apparentTemperatureMax)
      ..writeByte(5)
      ..write(obj.apparentTemperatureMin)
      ..writeByte(6)
      ..write(obj.uvIndexMax)
      ..writeByte(7)
      ..write(obj.rainSum)
      ..writeByte(8)
      ..write(obj.snowfallSum)
      ..writeByte(9)
      ..write(obj.windSpeed10mMax);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeatherDailyForecastHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
