import 'api_param.dart';

/// Downscaled climate projection variables, all daily.
enum ClimateParam implements ApiParam {
  temperature2mMax('temperature_2m_max'),
  temperature2mMin('temperature_2m_min'),
  temperature2mMean('temperature_2m_mean'),
  cloudCoverMean('cloud_cover_mean'),
  relativeHumidity2mMax('relative_humidity_2m_max'),
  relativeHumidity2mMin('relative_humidity_2m_min'),
  relativeHumidity2mMean('relative_humidity_2m_mean'),
  soilMoisture0To10cmMean('soil_moisture_0_to_10cm_mean'),
  precipitationSum('precipitation_sum'),
  rainSum('rain_sum'),
  snowfallSum('snowfall_sum'),
  windSpeed10mMean('wind_speed_10m_mean'),
  windSpeed10mMax('wind_speed_10m_max'),
  pressureMslMean('pressure_msl_mean'),
  shortwaveRadiationSum('shortwave_radiation_sum');

  const ClimateParam(this.value);

  @override
  final String value;
}

/// Downscaled CMIP6 models that can be requested.
enum ClimateModel implements ApiParam {
  cmccCm2Vhr4('CMCC_CM2_VHR4'),
  fgoalsF3H('FGOALS_f3_H'),
  hiramSitHr('HiRAM_SIT_HR'),
  mriAgcm32S('MRI_AGCM3_2_S'),
  ecEarth3pHr('EC_Earth3P_HR'),
  mpiEsm12Xr('MPI_ESM1_2_XR'),
  nicam168s('NICAM16_8S');

  const ClimateModel(this.value);

  @override
  final String value;
}
