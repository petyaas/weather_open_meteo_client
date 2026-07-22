import 'api_param.dart';

/// Reanalysis variables available at hourly resolution.
enum HistoricalHourlyParam implements ApiParam {
  temperature2m('temperature_2m'),
  relativeHumidity2m('relative_humidity_2m'),
  dewPoint2m('dew_point_2m'),
  apparentTemperature('apparent_temperature'),
  pressureMsl('pressure_msl'),
  surfacePressure('surface_pressure'),
  precipitation('precipitation'),
  rain('rain'),
  snowfall('snowfall'),
  cloudCover('cloud_cover'),
  cloudCoverLow('cloud_cover_low'),
  cloudCoverMid('cloud_cover_mid'),
  cloudCoverHigh('cloud_cover_high'),
  shortwaveRadiation('shortwave_radiation'),
  directRadiation('direct_radiation'),
  directNormalIrradiance('direct_normal_irradiance'),
  diffuseRadiation('diffuse_radiation'),
  globalTiltedIrradiance('global_tilted_irradiance'),
  sunshineDuration('sunshine_duration'),
  windSpeed10m('wind_speed_10m'),
  windSpeed100m('wind_speed_100m'),
  windDirection10m('wind_direction_10m'),
  windDirection100m('wind_direction_100m'),
  windGusts10m('wind_gusts_10m'),
  et0FaoEvapotranspiration('et0_fao_evapotranspiration'),
  weatherCode('weather_code'),
  snowDepth('snow_depth'),
  vapourPressureDeficit('vapour_pressure_deficit'),
  soilTemperature0To7cm('soil_temperature_0_to_7cm'),
  soilTemperature7To28cm('soil_temperature_7_to_28cm'),
  soilTemperature28To100cm('soil_temperature_28_to_100cm'),
  soilTemperature100To255cm('soil_temperature_100_to_255cm'),
  soilMoisture0To7cm('soil_moisture_0_to_7cm'),
  soilMoisture7To28cm('soil_moisture_7_to_28cm'),
  soilMoisture28To100cm('soil_moisture_28_to_100cm'),
  soilMoisture100To255cm('soil_moisture_100_to_255cm');

  const HistoricalHourlyParam(this.value);

  @override
  final String value;
}

/// Reanalysis aggregations at daily resolution.
enum HistoricalDailyParam implements ApiParam {
  weatherCode('weather_code'),
  temperature2mMax('temperature_2m_max'),
  temperature2mMin('temperature_2m_min'),
  apparentTemperatureMax('apparent_temperature_max'),
  apparentTemperatureMin('apparent_temperature_min'),
  precipitationSum('precipitation_sum'),
  rainSum('rain_sum'),
  snowfallSum('snowfall_sum'),
  precipitationHours('precipitation_hours'),
  sunrise('sunrise'),
  sunset('sunset'),
  sunshineDuration('sunshine_duration'),
  daylightDuration('daylight_duration'),
  windSpeed10mMax('wind_speed_10m_max'),
  windGusts10mMax('wind_gusts_10m_max'),
  windDirection10mDominant('wind_direction_10m_dominant'),
  shortwaveRadiationSum('shortwave_radiation_sum'),
  et0FaoEvapotranspiration('et0_fao_evapotranspiration');

  const HistoricalDailyParam(this.value);

  @override
  final String value;
}
