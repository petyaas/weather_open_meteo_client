// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historical_daily_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoricalDailyUnits _$HistoricalDailyUnitsFromJson(
  Map<String, dynamic> json,
) => HistoricalDailyUnits(
  time: json['time'] as String?,
  weatherCode: json['weather_code'] as String?,
  temperature2mMax: json['temperature_2m_max'] as String?,
  temperature2mMin: json['temperature_2m_min'] as String?,
  apparentTemperatureMax: json['apparent_temperature_max'] as String?,
  apparentTemperatureMin: json['apparent_temperature_min'] as String?,
  precipitationSum: json['precipitation_sum'] as String?,
  rainSum: json['rain_sum'] as String?,
  snowfallSum: json['snowfall_sum'] as String?,
  precipitationHours: json['precipitation_hours'] as String?,
  sunrise: json['sunrise'] as String?,
  sunset: json['sunset'] as String?,
  sunshineDuration: json['sunshine_duration'] as String?,
  daylightDuration: json['daylight_duration'] as String?,
  windSpeed10mMax: json['wind_speed_10m_max'] as String?,
  windGusts10mMax: json['wind_gusts_10m_max'] as String?,
  windDirection10mDominant: json['wind_direction_10m_dominant'] as String?,
  shortwaveRadiationSum: json['shortwave_radiation_sum'] as String?,
  et0FaoEvapotranspiration: json['et0_fao_evapotranspiration'] as String?,
);

Map<String, dynamic> _$HistoricalDailyUnitsToJson(
  HistoricalDailyUnits instance,
) => <String, dynamic>{
  'time': ?instance.time,
  'weather_code': ?instance.weatherCode,
  'temperature_2m_max': ?instance.temperature2mMax,
  'temperature_2m_min': ?instance.temperature2mMin,
  'apparent_temperature_max': ?instance.apparentTemperatureMax,
  'apparent_temperature_min': ?instance.apparentTemperatureMin,
  'precipitation_sum': ?instance.precipitationSum,
  'rain_sum': ?instance.rainSum,
  'snowfall_sum': ?instance.snowfallSum,
  'precipitation_hours': ?instance.precipitationHours,
  'sunrise': ?instance.sunrise,
  'sunset': ?instance.sunset,
  'sunshine_duration': ?instance.sunshineDuration,
  'daylight_duration': ?instance.daylightDuration,
  'wind_speed_10m_max': ?instance.windSpeed10mMax,
  'wind_gusts_10m_max': ?instance.windGusts10mMax,
  'wind_direction_10m_dominant': ?instance.windDirection10mDominant,
  'shortwave_radiation_sum': ?instance.shortwaveRadiationSum,
  'et0_fao_evapotranspiration': ?instance.et0FaoEvapotranspiration,
};
