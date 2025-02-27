// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_weather_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WeatherDailyAdapter extends TypeAdapter<WeatherDaily> {
  @override
  final int typeId = 2;

  @override
  WeatherDaily read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WeatherDaily(
      time: (fields[0] as List).cast<String>(),
      temperature2mMax: (fields[1] as List).cast<num>(),
      temperature2mMin: (fields[2] as List).cast<num>(),
      apparentTemperatureMax: (fields[3] as List).cast<num>(),
      apparentTemperatureMin: (fields[4] as List).cast<num>(),
      sunrise: (fields[5] as List).cast<String>(),
      sunset: (fields[6] as List).cast<String>(),
      daylightDuration: (fields[7] as List).cast<num>(),
      sunshineDuration: (fields[8] as List).cast<num>(),
      uvIndexMax: (fields[9] as List).cast<num>(),
      rainSum: (fields[10] as List).cast<num?>(),
      windSpeed: (fields[11] as List).cast<num?>(),
    );
  }

  @override
  void write(BinaryWriter writer, WeatherDaily obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.time)
      ..writeByte(1)
      ..write(obj.temperature2mMax)
      ..writeByte(2)
      ..write(obj.temperature2mMin)
      ..writeByte(3)
      ..write(obj.apparentTemperatureMax)
      ..writeByte(4)
      ..write(obj.apparentTemperatureMin)
      ..writeByte(5)
      ..write(obj.sunrise)
      ..writeByte(6)
      ..write(obj.sunset)
      ..writeByte(7)
      ..write(obj.daylightDuration)
      ..writeByte(8)
      ..write(obj.sunshineDuration)
      ..writeByte(9)
      ..write(obj.uvIndexMax)
      ..writeByte(10)
      ..write(obj.rainSum)
      ..writeByte(11)
      ..write(obj.windSpeed);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeatherDailyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
