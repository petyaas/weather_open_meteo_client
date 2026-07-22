import 'api_param.dart';

/// Pollutant, pollen and air quality index variables.
enum AirQualityParam implements ApiParam {
  pm10('pm10'),
  pm25('pm2_5'),
  carbonMonoxide('carbon_monoxide'),
  nitrogenDioxide('nitrogen_dioxide'),
  sulphurDioxide('sulphur_dioxide'),
  ozone('ozone'),
  carbonDioxide('carbon_dioxide'),
  ammonia('ammonia'),
  aerosolOpticalDepth('aerosol_optical_depth'),
  methane('methane'),
  dust('dust'),
  uvIndex('uv_index'),
  uvIndexClearSky('uv_index_clear_sky'),
  alderPollen('alder_pollen'),
  birchPollen('birch_pollen'),
  grassPollen('grass_pollen'),
  mugwortPollen('mugwort_pollen'),
  olivePollen('olive_pollen'),
  ragweedPollen('ragweed_pollen'),
  europeanAqi('european_aqi'),
  europeanAqiPm25('european_aqi_pm2_5'),
  europeanAqiPm10('european_aqi_pm10'),
  europeanAqiNitrogenDioxide('european_aqi_nitrogen_dioxide'),
  europeanAqiOzone('european_aqi_ozone'),
  europeanAqiSulphurDioxide('european_aqi_sulphur_dioxide'),
  usAqi('us_aqi'),
  usAqiPm25('us_aqi_pm2_5'),
  usAqiPm10('us_aqi_pm10'),
  usAqiNitrogenDioxide('us_aqi_nitrogen_dioxide'),
  usAqiOzone('us_aqi_ozone'),
  usAqiSulphurDioxide('us_aqi_sulphur_dioxide'),
  usAqiCarbonMonoxide('us_aqi_carbon_monoxide');

  const AirQualityParam(this.value);

  @override
  final String value;
}

/// Atmosphere models that can be requested.
enum AirQualityDomain implements ApiParam {
  auto('auto'),
  camsEurope('cams_europe'),
  camsGlobal('cams_global');

  const AirQualityDomain(this.value);

  @override
  final String value;
}
