import 'api_param.dart';

/// Satellite-derived solar radiation variables at hourly resolution.
enum SatelliteHourlyParam implements ApiParam {
  shortwaveRadiation('shortwave_radiation'),
  diffuseRadiation('diffuse_radiation'),
  directRadiation('direct_radiation'),
  directNormalIrradiance('direct_normal_irradiance'),
  globalTiltedIrradiance('global_tilted_irradiance'),
  shortwaveRadiationClearSky('shortwave_radiation_clear_sky'),
  terrestrialRadiation('terrestrial_radiation'),
  shortwaveRadiationInstant('shortwave_radiation_instant'),
  directRadiationInstant('direct_radiation_instant'),
  diffuseRadiationInstant('diffuse_radiation_instant'),
  directNormalIrradianceInstant('direct_normal_irradiance_instant'),
  shortwaveRadiationClearSkyInstant('shortwave_radiation_clear_sky_instant'),
  globalTiltedIrradianceInstant('global_tilted_irradiance_instant'),
  terrestrialRadiationInstant('terrestrial_radiation_instant'),
  isDay('is_day'),
  sunshineDuration('sunshine_duration');

  const SatelliteHourlyParam(this.value);

  @override
  final String value;
}

/// Sun and radiation aggregations at daily resolution.
enum SatelliteDailyParam implements ApiParam {
  sunrise('sunrise'),
  sunset('sunset'),
  daylightDuration('daylight_duration'),
  sunshineDuration('sunshine_duration'),
  shortwaveRadiationSum('shortwave_radiation_sum');

  const SatelliteDailyParam(this.value);

  @override
  final String value;
}

/// Satellite products that can be requested.
enum SatelliteModel implements ApiParam {
  satelliteRadiationSeamless('satellite_radiation_seamless'),
  satelliteRadiationDwdMtg('dwd_sis_europe_africa_v4'),
  satelliteRadiationEumetsatMsg('eumetsat_lsa_saf_msg'),
  satelliteRadiationEumetsatIodc('eumetsat_lsa_saf_iodc'),
  satelliteRadiationEumetsatSarah3('eumetsat_sarah3'),
  satelliteRadiationJmaHimawari('jma_jaxa_himawari'),
  satelliteRadiationJmaMtg('jma_jaxa_mtg_fci'),

  /// NOAA GOES-19, covering North and South America.
  noaaGoes19('noaa_goes19');

  const SatelliteModel(this.value);

  @override
  final String value;
}
