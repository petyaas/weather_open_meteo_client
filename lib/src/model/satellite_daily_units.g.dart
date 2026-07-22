// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'satellite_daily_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SatelliteDailyUnits _$SatelliteDailyUnitsFromJson(Map<String, dynamic> json) =>
    SatelliteDailyUnits(
      time: json['time'] as String?,
      sunrise: json['sunrise'] as String?,
      sunset: json['sunset'] as String?,
      daylightDuration: json['daylight_duration'] as String?,
      sunshineDuration: json['sunshine_duration'] as String?,
      shortwaveRadiationSum: json['shortwave_radiation_sum'] as String?,
    );

Map<String, dynamic> _$SatelliteDailyUnitsToJson(
  SatelliteDailyUnits instance,
) => <String, dynamic>{
  'time': ?instance.time,
  'sunrise': ?instance.sunrise,
  'sunset': ?instance.sunset,
  'daylight_duration': ?instance.daylightDuration,
  'sunshine_duration': ?instance.sunshineDuration,
  'shortwave_radiation_sum': ?instance.shortwaveRadiationSum,
};
