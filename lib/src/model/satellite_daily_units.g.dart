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
  if (instance.time case final value?) 'time': value,
  if (instance.sunrise case final value?) 'sunrise': value,
  if (instance.sunset case final value?) 'sunset': value,
  if (instance.daylightDuration case final value?) 'daylight_duration': value,
  if (instance.sunshineDuration case final value?) 'sunshine_duration': value,
  if (instance.shortwaveRadiationSum case final value?)
    'shortwave_radiation_sum': value,
};
