// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historical_daily.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoricalDaily _$HistoricalDailyFromJson(
  Map<String, dynamic> json,
) => HistoricalDaily(
  time: const TimeListConverter().fromJson(json['time'] as List),
  weatherCode:
      (json['weather_code'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toInt())
          .toList(),
  temperature2mMax:
      (json['temperature_2m_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  temperature2mMin:
      (json['temperature_2m_min'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  apparentTemperatureMax:
      (json['apparent_temperature_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  apparentTemperatureMin:
      (json['apparent_temperature_min'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  precipitationSum:
      (json['precipitation_sum'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  rainSum:
      (json['rain_sum'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  snowfallSum:
      (json['snowfall_sum'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  precipitationHours:
      (json['precipitation_hours'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  sunrise: const NullableTimeListConverter().fromJson(json['sunrise'] as List?),
  sunset: const NullableTimeListConverter().fromJson(json['sunset'] as List?),
  sunshineDuration:
      (json['sunshine_duration'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  daylightDuration:
      (json['daylight_duration'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windSpeed10mMax:
      (json['wind_speed_10m_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windGusts10mMax:
      (json['wind_gusts_10m_max'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  windDirection10mDominant:
      (json['wind_direction_10m_dominant'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  shortwaveRadiationSum:
      (json['shortwave_radiation_sum'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
  et0FaoEvapotranspiration:
      (json['et0_fao_evapotranspiration'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList(),
);

Map<String, dynamic> _$HistoricalDailyToJson(
  HistoricalDaily instance,
) => <String, dynamic>{
  'time': const TimeListConverter().toJson(instance.time),
  if (instance.weatherCode case final value?) 'weather_code': value,
  if (instance.temperature2mMax case final value?) 'temperature_2m_max': value,
  if (instance.temperature2mMin case final value?) 'temperature_2m_min': value,
  if (instance.apparentTemperatureMax case final value?)
    'apparent_temperature_max': value,
  if (instance.apparentTemperatureMin case final value?)
    'apparent_temperature_min': value,
  if (instance.precipitationSum case final value?) 'precipitation_sum': value,
  if (instance.rainSum case final value?) 'rain_sum': value,
  if (instance.snowfallSum case final value?) 'snowfall_sum': value,
  if (instance.precipitationHours case final value?)
    'precipitation_hours': value,
  if (const NullableTimeListConverter().toJson(instance.sunrise)
      case final value?)
    'sunrise': value,
  if (const NullableTimeListConverter().toJson(instance.sunset)
      case final value?)
    'sunset': value,
  if (instance.sunshineDuration case final value?) 'sunshine_duration': value,
  if (instance.daylightDuration case final value?) 'daylight_duration': value,
  if (instance.windSpeed10mMax case final value?) 'wind_speed_10m_max': value,
  if (instance.windGusts10mMax case final value?) 'wind_gusts_10m_max': value,
  if (instance.windDirection10mDominant case final value?)
    'wind_direction_10m_dominant': value,
  if (instance.shortwaveRadiationSum case final value?)
    'shortwave_radiation_sum': value,
  if (instance.et0FaoEvapotranspiration case final value?)
    'et0_fao_evapotranspiration': value,
};
