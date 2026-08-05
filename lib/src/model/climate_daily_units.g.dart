// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'climate_daily_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClimateDailyUnits _$ClimateDailyUnitsFromJson(Map<String, dynamic> json) =>
    ClimateDailyUnits(
      time: json['time'] as String?,
      temperature2mMax: json['temperature_2m_max'] as String?,
      temperature2mMin: json['temperature_2m_min'] as String?,
      temperature2mMean: json['temperature_2m_mean'] as String?,
      cloudCoverMean: json['cloud_cover_mean'] as String?,
      relativeHumidity2mMax: json['relative_humidity_2m_max'] as String?,
      relativeHumidity2mMin: json['relative_humidity_2m_min'] as String?,
      relativeHumidity2mMean: json['relative_humidity_2m_mean'] as String?,
      soilMoisture0To10cmMean: json['soil_moisture_0_to_10cm_mean'] as String?,
      precipitationSum: json['precipitation_sum'] as String?,
      rainSum: json['rain_sum'] as String?,
      snowfallSum: json['snowfall_sum'] as String?,
      windSpeed10mMean: json['wind_speed_10m_mean'] as String?,
      windSpeed10mMax: json['wind_speed_10m_max'] as String?,
      pressureMslMean: json['pressure_msl_mean'] as String?,
      shortwaveRadiationSum: json['shortwave_radiation_sum'] as String?,
    );

Map<String, dynamic> _$ClimateDailyUnitsToJson(
  ClimateDailyUnits instance,
) => <String, dynamic>{
  if (instance.time case final value?) 'time': value,
  if (instance.temperature2mMax case final value?) 'temperature_2m_max': value,
  if (instance.temperature2mMin case final value?) 'temperature_2m_min': value,
  if (instance.temperature2mMean case final value?)
    'temperature_2m_mean': value,
  if (instance.cloudCoverMean case final value?) 'cloud_cover_mean': value,
  if (instance.relativeHumidity2mMax case final value?)
    'relative_humidity_2m_max': value,
  if (instance.relativeHumidity2mMin case final value?)
    'relative_humidity_2m_min': value,
  if (instance.relativeHumidity2mMean case final value?)
    'relative_humidity_2m_mean': value,
  if (instance.soilMoisture0To10cmMean case final value?)
    'soil_moisture_0_to_10cm_mean': value,
  if (instance.precipitationSum case final value?) 'precipitation_sum': value,
  if (instance.rainSum case final value?) 'rain_sum': value,
  if (instance.snowfallSum case final value?) 'snowfall_sum': value,
  if (instance.windSpeed10mMean case final value?) 'wind_speed_10m_mean': value,
  if (instance.windSpeed10mMax case final value?) 'wind_speed_10m_max': value,
  if (instance.pressureMslMean case final value?) 'pressure_msl_mean': value,
  if (instance.shortwaveRadiationSum case final value?)
    'shortwave_radiation_sum': value,
};
