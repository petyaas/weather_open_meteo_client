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

Map<String, dynamic> _$ClimateDailyUnitsToJson(ClimateDailyUnits instance) =>
    <String, dynamic>{
      'time': ?instance.time,
      'temperature_2m_max': ?instance.temperature2mMax,
      'temperature_2m_min': ?instance.temperature2mMin,
      'temperature_2m_mean': ?instance.temperature2mMean,
      'cloud_cover_mean': ?instance.cloudCoverMean,
      'relative_humidity_2m_max': ?instance.relativeHumidity2mMax,
      'relative_humidity_2m_min': ?instance.relativeHumidity2mMin,
      'relative_humidity_2m_mean': ?instance.relativeHumidity2mMean,
      'soil_moisture_0_to_10cm_mean': ?instance.soilMoisture0To10cmMean,
      'precipitation_sum': ?instance.precipitationSum,
      'rain_sum': ?instance.rainSum,
      'snowfall_sum': ?instance.snowfallSum,
      'wind_speed_10m_mean': ?instance.windSpeed10mMean,
      'wind_speed_10m_max': ?instance.windSpeed10mMax,
      'pressure_msl_mean': ?instance.pressureMslMean,
      'shortwave_radiation_sum': ?instance.shortwaveRadiationSum,
    };
