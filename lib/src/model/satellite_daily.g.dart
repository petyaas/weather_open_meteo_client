// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'satellite_daily.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SatelliteDaily _$SatelliteDailyFromJson(
  Map<String, dynamic> json,
) => SatelliteDaily(
  time: const TimeListConverter().fromJson(json['time'] as List),
  sunrise: const NullableTimeListConverter().fromJson(json['sunrise'] as List?),
  sunset: const NullableTimeListConverter().fromJson(json['sunset'] as List?),
  daylightDuration: (json['daylight_duration'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  sunshineDuration: (json['sunshine_duration'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
  shortwaveRadiationSum: (json['shortwave_radiation_sum'] as List<dynamic>?)
      ?.map((e) => (e as num?)?.toDouble())
      .toList(),
);

Map<String, dynamic> _$SatelliteDailyToJson(SatelliteDaily instance) =>
    <String, dynamic>{
      'time': const TimeListConverter().toJson(instance.time),
      'sunrise': ?const NullableTimeListConverter().toJson(instance.sunrise),
      'sunset': ?const NullableTimeListConverter().toJson(instance.sunset),
      'daylight_duration': ?instance.daylightDuration,
      'sunshine_duration': ?instance.sunshineDuration,
      'shortwave_radiation_sum': ?instance.shortwaveRadiationSum,
    };
