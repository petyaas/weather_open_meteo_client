import 'api_param.dart';

/// Weather variables available at hourly resolution.
///
/// Pass these to `OpenMeteoApi.getWeatherByCoordinate(hourly: ...)`. The
/// matching values come back on `Weather.hourly` under the same name.
enum HourlyParam implements ApiParam {
  temperature2m('temperature_2m'),
  relativeHumidity2m('relative_humidity_2m'),
  dewPoint2m('dew_point_2m'),
  apparentTemperature('apparent_temperature'),
  pressureMsl('pressure_msl'),
  surfacePressure('surface_pressure'),
  cloudCover('cloud_cover'),
  cloudCoverLow('cloud_cover_low'),
  cloudCoverMid('cloud_cover_mid'),
  cloudCoverHigh('cloud_cover_high'),
  windSpeed10m('wind_speed_10m'),
  windSpeed80m('wind_speed_80m'),
  windSpeed120m('wind_speed_120m'),
  windSpeed180m('wind_speed_180m'),
  windDirection10m('wind_direction_10m'),
  windDirection80m('wind_direction_80m'),
  windDirection120m('wind_direction_120m'),
  windDirection180m('wind_direction_180m'),
  windGusts10m('wind_gusts_10m'),
  shortwaveRadiation('shortwave_radiation'),
  directRadiation('direct_radiation'),
  directNormalIrradiance('direct_normal_irradiance'),
  diffuseRadiation('diffuse_radiation'),
  globalTiltedIrradiance('global_tilted_irradiance'),
  vapourPressureDeficit('vapour_pressure_deficit'),
  cape('cape'),
  evapotranspiration('evapotranspiration'),
  et0FaoEvapotranspiration('et0_fao_evapotranspiration'),
  precipitation('precipitation'),
  precipitationProbability('precipitation_probability'),
  snowfall('snowfall'),
  rain('rain'),
  showers('showers'),
  weatherCode('weather_code'),
  snowDepth('snow_depth'),
  freezingLevelHeight('freezing_level_height'),
  visibility('visibility'),
  isDay('is_day'),
  soilTemperature0cm('soil_temperature_0cm'),
  soilTemperature6cm('soil_temperature_6cm'),
  soilTemperature18cm('soil_temperature_18cm'),
  soilTemperature54cm('soil_temperature_54cm'),
  soilMoisture0To1cm('soil_moisture_0_to_1cm'),
  soilMoisture1To3cm('soil_moisture_1_to_3cm'),
  soilMoisture3To9cm('soil_moisture_3_to_9cm'),
  soilMoisture9To27cm('soil_moisture_9_to_27cm'),
  soilMoisture27To81cm('soil_moisture_27_to_81cm');

  const HourlyParam(this.value);

  /// The variable name as the Open-Meteo API expects it.
  @override
  final String value;
}
