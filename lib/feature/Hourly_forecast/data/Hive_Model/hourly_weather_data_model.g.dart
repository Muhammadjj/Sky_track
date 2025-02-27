// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hourly_weather_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WeatherHourlyAdapter extends TypeAdapter<WeatherHourly> {
  @override
  final int typeId = 4;

  @override
  WeatherHourly read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WeatherHourly(
      time: (fields[0] as List).cast<String>(),
      temperature: (fields[1] as List).cast<num>(),
      humidity: (fields[2] as List).cast<int>(),
      isDay: (fields[3] as List).cast<int>(),
      weatherCode: (fields[4] as List).cast<int>(),
      image: (fields[5] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, WeatherHourly obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.time)
      ..writeByte(1)
      ..write(obj.temperature)
      ..writeByte(2)
      ..write(obj.humidity)
      ..writeByte(3)
      ..write(obj.isDay)
      ..writeByte(4)
      ..write(obj.weatherCode)
      ..writeByte(5)
      ..write(obj.image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeatherHourlyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
