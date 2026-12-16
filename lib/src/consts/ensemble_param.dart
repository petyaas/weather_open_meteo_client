import 'api_param.dart';

/// Variables available from the ensemble models, at hourly resolution.
enum EnsembleParam implements ApiParam {
  temperature2m('temperature_2m'),
  relativeHumidity2m('relative_humidity_2m'),
  dewPoint2m('dew_point_2m'),
  apparentTemperature('apparent_temperature'),
  pressureMsl('pressure_msl'),
  surfacePressure('surface_pressure'),
  cloudCover('cloud_cover'),
  windSpeed10m('wind_speed_10m'),
  windSpeed80m('wind_speed_80m'),
  windSpeed100m('wind_speed_100m'),
  windSpeed120m('wind_speed_120m'),
  windDirection10m('wind_direction_10m'),
  windDirection80m('wind_direction_80m'),
  windDirection100m('wind_direction_100m'),
  windDirection120m('wind_direction_120m'),
  windGusts10m('wind_gusts_10m'),
  shortwaveRadiation('shortwave_radiation'),
  directRadiation('direct_radiation'),
  directNormalIrradiance('direct_normal_irradiance'),
  diffuseRadiation('diffuse_radiation'),
  globalTiltedIrradiance('global_tilted_irradiance'),
  sunshineDuration('sunshine_duration'),
  vapourPressureDeficit('vapour_pressure_deficit'),
  evapotranspiration('evapotranspiration'),
  et0FaoEvapotranspiration('et0_fao_evapotranspiration'),
  weatherCode('weather_code'),
  precipitation('precipitation'),
  snowfall('snowfall'),
  rain('rain'),
  snowDepth('snow_depth'),
  freezingLevelHeight('freezing_level_height'),
  visibility('visibility'),
  cape('cape'),
  surfaceTemperature('surface_temperature'),
  soilTemperature0To10cm('soil_temperature_0_to_10cm'),
  soilTemperature10To40cm('soil_temperature_10_to_40cm'),
  soilTemperature40To100cm('soil_temperature_40_to_100cm'),
  soilTemperature100To200cm('soil_temperature_100_to_200cm'),
  soilMoisture0To10cm('soil_moisture_0_to_10cm'),
  soilMoisture10To40cm('soil_moisture_10_to_40cm'),
  soilMoisture40To100cm('soil_moisture_40_to_100cm'),
  soilMoisture100To200cm('soil_moisture_100_to_200cm');

  const EnsembleParam(this.value);

  @override
  final String value;
}

/// Ensemble models that can be requested.
enum EnsembleModel implements ApiParam {
  iconSeamlessEps('icon_seamless_eps'),
  iconGlobalEps('icon_global_eps'),
  iconEuEps('icon_eu_eps'),
  iconD2Eps('icon_d2_eps'),
  gfsSeamless('gfs_seamless'),
  gfs025('ncep_gefs025'),
  gfs05('ncep_gefs05'),
  aigefs025('ncep_aigefs025'),
  ecmwfIfs025('ecmwf_ifs025_ensemble'),
  ecmwfAifs025('ecmwf_aifs025_ensemble'),
  gemGlobal('gem_global'),
  bomAccessGlobal('bom_access_global'),
  ukmoGlobal20km('ukmo_global_ensemble_20km'),
  ukmoUk2km('ukmo_uk_ensemble_2km'),
  meteoswissIconCh1('meteoswiss_icon_ch1'),
  meteoswissIconCh2('meteoswiss_icon_ch2'),
  googleWeathernext2('google_weathernext2_ensemble'),

  /// ECMWF IFS at 0.1° (about 9 km), globally.
  ecmwfIfs01('ecmwf_ifs01_ensemble'),

  /// ECMWF IFS at 9 km (O1280), Europe only.
  ecmwfIfsEurope('ecmwf_ifs_europe_ensemble'),

  /// ECMWF AIFS at 31 km (N320), Europe only.
  ecmwfAifsEurope('ecmwf_aifs_europe_ensemble'),

  /// NOAA RRFS at 3 km, continental US only.
  ncepRrfsConus('ncep_rrfs_conus_ensemble');

  const EnsembleModel(this.value);

  @override
  final String value;
}
