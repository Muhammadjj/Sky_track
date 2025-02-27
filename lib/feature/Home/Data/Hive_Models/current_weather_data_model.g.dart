// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_weather_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WeatherDataModelAdapter extends TypeAdapter<WeatherDataModel> {
  @override
  final int typeId = 1;

  @override
  WeatherDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WeatherDataModel(
      time: fields[0] as String,
      temperature: fields[1] as num,
      isDay: fields[2] as int,
      weatherCode: fields[3] as int,
    );
  }

  @override
  void write(BinaryWriter writer, WeatherDataModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.time)
      ..writeByte(1)
      ..write(obj.temperature)
      ..writeByte(2)
      ..write(obj.isDay)
      ..writeByte(3)
      ..write(obj.weatherCode);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeatherDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
