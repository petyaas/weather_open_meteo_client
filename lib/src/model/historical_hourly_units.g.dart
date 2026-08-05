// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historical_hourly_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoricalHourlyUnits _$HistoricalHourlyUnitsFromJson(
  Map<String, dynamic> json,
) => HistoricalHourlyUnits(
  time: json['time'] as String?,
  temperature2m: json['temperature_2m'] as String?,
  relativeHumidity2m: json['relative_humidity_2m'] as String?,
  dewPoint2m: json['dew_point_2m'] as String?,
  apparentTemperature: json['apparent_temperature'] as String?,
  pressureMsl: json['pressure_msl'] as String?,
  surfacePressure: json['surface_pressure'] as String?,
  precipitation: json['precipitation'] as String?,
  rain: json['rain'] as String?,
  snowfall: json['snowfall'] as String?,
  cloudCover: json['cloud_cover'] as String?,
  cloudCoverLow: json['cloud_cover_low'] as String?,
  cloudCoverMid: json['cloud_cover_mid'] as String?,
  cloudCoverHigh: json['cloud_cover_high'] as String?,
  shortwaveRadiation: json['shortwave_radiation'] as String?,
  directRadiation: json['direct_radiation'] as String?,
  directNormalIrradiance: json['direct_normal_irradiance'] as String?,
  diffuseRadiation: json['diffuse_radiation'] as String?,
  globalTiltedIrradiance: json['global_tilted_irradiance'] as String?,
  sunshineDuration: json['sunshine_duration'] as String?,
  windSpeed10m: json['wind_speed_10m'] as String?,
  windSpeed100m: json['wind_speed_100m'] as String?,
  windDirection10m: json['wind_direction_10m'] as String?,
  windDirection100m: json['wind_direction_100m'] as String?,
  windGusts10m: json['wind_gusts_10m'] as String?,
  et0FaoEvapotranspiration: json['et0_fao_evapotranspiration'] as String?,
  weatherCode: json['weather_code'] as String?,
  snowDepth: json['snow_depth'] as String?,
  vapourPressureDeficit: json['vapour_pressure_deficit'] as String?,
  soilTemperature0To7cm: json['soil_temperature_0_to_7cm'] as String?,
  soilTemperature7To28cm: json['soil_temperature_7_to_28cm'] as String?,
  soilTemperature28To100cm: json['soil_temperature_28_to_100cm'] as String?,
  soilTemperature100To255cm: json['soil_temperature_100_to_255cm'] as String?,
  soilMoisture0To7cm: json['soil_moisture_0_to_7cm'] as String?,
  soilMoisture7To28cm: json['soil_moisture_7_to_28cm'] as String?,
  soilMoisture28To100cm: json['soil_moisture_28_to_100cm'] as String?,
  soilMoisture100To255cm: json['soil_moisture_100_to_255cm'] as String?,
);

Map<String, dynamic> _$HistoricalHourlyUnitsToJson(
  HistoricalHourlyUnits instance,
) => <String, dynamic>{
  if (instance.time case final value?) 'time': value,
  if (instance.temperature2m case final value?) 'temperature_2m': value,
  if (instance.relativeHumidity2m case final value?)
    'relative_humidity_2m': value,
  if (instance.dewPoint2m case final value?) 'dew_point_2m': value,
  if (instance.apparentTemperature case final value?)
    'apparent_temperature': value,
  if (instance.pressureMsl case final value?) 'pressure_msl': value,
  if (instance.surfacePressure case final value?) 'surface_pressure': value,
  if (instance.precipitation case final value?) 'precipitation': value,
  if (instance.rain case final value?) 'rain': value,
  if (instance.snowfall case final value?) 'snowfall': value,
  if (instance.cloudCover case final value?) 'cloud_cover': value,
  if (instance.cloudCoverLow case final value?) 'cloud_cover_low': value,
  if (instance.cloudCoverMid case final value?) 'cloud_cover_mid': value,
  if (instance.cloudCoverHigh case final value?) 'cloud_cover_high': value,
  if (instance.shortwaveRadiation case final value?)
    'shortwave_radiation': value,
  if (instance.directRadiation case final value?) 'direct_radiation': value,
  if (instance.directNormalIrradiance case final value?)
    'direct_normal_irradiance': value,
  if (instance.diffuseRadiation case final value?) 'diffuse_radiation': value,
  if (instance.globalTiltedIrradiance case final value?)
    'global_tilted_irradiance': value,
  if (instance.sunshineDuration case final value?) 'sunshine_duration': value,
  if (instance.windSpeed10m case final value?) 'wind_speed_10m': value,
  if (instance.windSpeed100m case final value?) 'wind_speed_100m': value,
  if (instance.windDirection10m case final value?) 'wind_direction_10m': value,
  if (instance.windDirection100m case final value?)
    'wind_direction_100m': value,
  if (instance.windGusts10m case final value?) 'wind_gusts_10m': value,
  if (instance.et0FaoEvapotranspiration case final value?)
    'et0_fao_evapotranspiration': value,
  if (instance.weatherCode case final value?) 'weather_code': value,
  if (instance.snowDepth case final value?) 'snow_depth': value,
  if (instance.vapourPressureDeficit case final value?)
    'vapour_pressure_deficit': value,
  if (instance.soilTemperature0To7cm case final value?)
    'soil_temperature_0_to_7cm': value,
  if (instance.soilTemperature7To28cm case final value?)
    'soil_temperature_7_to_28cm': value,
  if (instance.soilTemperature28To100cm case final value?)
    'soil_temperature_28_to_100cm': value,
  if (instance.soilTemperature100To255cm case final value?)
    'soil_temperature_100_to_255cm': value,
  if (instance.soilMoisture0To7cm case final value?)
    'soil_moisture_0_to_7cm': value,
  if (instance.soilMoisture7To28cm case final value?)
    'soil_moisture_7_to_28cm': value,
  if (instance.soilMoisture28To100cm case final value?)
    'soil_moisture_28_to_100cm': value,
  if (instance.soilMoisture100To255cm case final value?)
    'soil_moisture_100_to_255cm': value,
};
