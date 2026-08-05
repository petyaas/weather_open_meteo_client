// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hourly_units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HourlyUnits _$HourlyUnitsFromJson(Map<String, dynamic> json) => HourlyUnits(
  time: json['time'] as String?,
  temperature2m: json['temperature_2m'] as String?,
  relativeHumidity2m: json['relative_humidity_2m'] as String?,
  dewPoint2m: json['dew_point_2m'] as String?,
  apparentTemperature: json['apparent_temperature'] as String?,
  pressureMsl: json['pressure_msl'] as String?,
  surfacePressure: json['surface_pressure'] as String?,
  cloudCover: json['cloud_cover'] as String?,
  cloudCoverLow: json['cloud_cover_low'] as String?,
  cloudCoverMid: json['cloud_cover_mid'] as String?,
  cloudCoverHigh: json['cloud_cover_high'] as String?,
  windSpeed10m: json['wind_speed_10m'] as String?,
  windSpeed80m: json['wind_speed_80m'] as String?,
  windSpeed120m: json['wind_speed_120m'] as String?,
  windSpeed180m: json['wind_speed_180m'] as String?,
  windDirection10m: json['wind_direction_10m'] as String?,
  windDirection80m: json['wind_direction_80m'] as String?,
  windDirection120m: json['wind_direction_120m'] as String?,
  windDirection180m: json['wind_direction_180m'] as String?,
  windGusts10m: json['wind_gusts_10m'] as String?,
  shortwaveRadiation: json['shortwave_radiation'] as String?,
  directRadiation: json['direct_radiation'] as String?,
  directNormalIrradiance: json['direct_normal_irradiance'] as String?,
  diffuseRadiation: json['diffuse_radiation'] as String?,
  globalTiltedIrradiance: json['global_tilted_irradiance'] as String?,
  vapourPressureDeficit: json['vapour_pressure_deficit'] as String?,
  cape: json['cape'] as String?,
  evapotranspiration: json['evapotranspiration'] as String?,
  et0FaoEvapotranspiration: json['et0_fao_evapotranspiration'] as String?,
  precipitation: json['precipitation'] as String?,
  precipitationProbability: json['precipitation_probability'] as String?,
  snowfall: json['snowfall'] as String?,
  rain: json['rain'] as String?,
  showers: json['showers'] as String?,
  weatherCode: json['weather_code'] as String?,
  snowDepth: json['snow_depth'] as String?,
  freezingLevelHeight: json['freezing_level_height'] as String?,
  visibility: json['visibility'] as String?,
  isDay: json['is_day'] as String?,
  soilTemperature0cm: json['soil_temperature_0cm'] as String?,
  soilTemperature6cm: json['soil_temperature_6cm'] as String?,
  soilTemperature18cm: json['soil_temperature_18cm'] as String?,
  soilTemperature54cm: json['soil_temperature_54cm'] as String?,
  soilMoisture0To1cm: json['soil_moisture_0_to_1cm'] as String?,
  soilMoisture1To3cm: json['soil_moisture_1_to_3cm'] as String?,
  soilMoisture3To9cm: json['soil_moisture_3_to_9cm'] as String?,
  soilMoisture9To27cm: json['soil_moisture_9_to_27cm'] as String?,
  soilMoisture27To81cm: json['soil_moisture_27_to_81cm'] as String?,
);

Map<String, dynamic> _$HourlyUnitsToJson(
  HourlyUnits instance,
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
  if (instance.cloudCover case final value?) 'cloud_cover': value,
  if (instance.cloudCoverLow case final value?) 'cloud_cover_low': value,
  if (instance.cloudCoverMid case final value?) 'cloud_cover_mid': value,
  if (instance.cloudCoverHigh case final value?) 'cloud_cover_high': value,
  if (instance.windSpeed10m case final value?) 'wind_speed_10m': value,
  if (instance.windSpeed80m case final value?) 'wind_speed_80m': value,
  if (instance.windSpeed120m case final value?) 'wind_speed_120m': value,
  if (instance.windSpeed180m case final value?) 'wind_speed_180m': value,
  if (instance.windDirection10m case final value?) 'wind_direction_10m': value,
  if (instance.windDirection80m case final value?) 'wind_direction_80m': value,
  if (instance.windDirection120m case final value?)
    'wind_direction_120m': value,
  if (instance.windDirection180m case final value?)
    'wind_direction_180m': value,
  if (instance.windGusts10m case final value?) 'wind_gusts_10m': value,
  if (instance.shortwaveRadiation case final value?)
    'shortwave_radiation': value,
  if (instance.directRadiation case final value?) 'direct_radiation': value,
  if (instance.directNormalIrradiance case final value?)
    'direct_normal_irradiance': value,
  if (instance.diffuseRadiation case final value?) 'diffuse_radiation': value,
  if (instance.globalTiltedIrradiance case final value?)
    'global_tilted_irradiance': value,
  if (instance.vapourPressureDeficit case final value?)
    'vapour_pressure_deficit': value,
  if (instance.cape case final value?) 'cape': value,
  if (instance.evapotranspiration case final value?)
    'evapotranspiration': value,
  if (instance.et0FaoEvapotranspiration case final value?)
    'et0_fao_evapotranspiration': value,
  if (instance.precipitation case final value?) 'precipitation': value,
  if (instance.precipitationProbability case final value?)
    'precipitation_probability': value,
  if (instance.snowfall case final value?) 'snowfall': value,
  if (instance.rain case final value?) 'rain': value,
  if (instance.showers case final value?) 'showers': value,
  if (instance.weatherCode case final value?) 'weather_code': value,
  if (instance.snowDepth case final value?) 'snow_depth': value,
  if (instance.freezingLevelHeight case final value?)
    'freezing_level_height': value,
  if (instance.visibility case final value?) 'visibility': value,
  if (instance.isDay case final value?) 'is_day': value,
  if (instance.soilTemperature0cm case final value?)
    'soil_temperature_0cm': value,
  if (instance.soilTemperature6cm case final value?)
    'soil_temperature_6cm': value,
  if (instance.soilTemperature18cm case final value?)
    'soil_temperature_18cm': value,
  if (instance.soilTemperature54cm case final value?)
    'soil_temperature_54cm': value,
  if (instance.soilMoisture0To1cm case final value?)
    'soil_moisture_0_to_1cm': value,
  if (instance.soilMoisture1To3cm case final value?)
    'soil_moisture_1_to_3cm': value,
  if (instance.soilMoisture3To9cm case final value?)
    'soil_moisture_3_to_9cm': value,
  if (instance.soilMoisture9To27cm case final value?)
    'soil_moisture_9_to_27cm': value,
  if (instance.soilMoisture27To81cm case final value?)
    'soil_moisture_27_to_81cm': value,
};
