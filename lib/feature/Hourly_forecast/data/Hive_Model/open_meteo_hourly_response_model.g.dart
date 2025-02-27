// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_meteo_hourly_response_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OpenMeteoHourlyResponseHiveAdapter
    extends TypeAdapter<OpenMeteoHourlyResponseHive> {
  @override
  final int typeId = 3;

  @override
  OpenMeteoHourlyResponseHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OpenMeteoHourlyResponseHive(
      hourly: fields[0] as WeatherHourly,
      daily: fields[1] as WeatherDaily,
    );
  }

  @override
  void write(BinaryWriter writer, OpenMeteoHourlyResponseHive obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.hourly)
      ..writeByte(1)
      ..write(obj.daily);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OpenMeteoHourlyResponseHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
