import 'api_param.dart';

/// Weather variables available at 15-minute resolution.
///
/// Pass these to `OpenMeteoApi.getWeatherByCoordinate(minutely15: ...)`. The
/// matching values come back on `Weather.minutely15` under the same name.
///
/// Only some models (ICON-D2, HRRR, AROME, ...) compute these natively, in
/// central Europe and North America; elsewhere the API interpolates hourly
/// data. `hail` is only available from ICON-D2 RUC.
enum Minutely15Param implements ApiParam {
  temperature2m('temperature_2m'),
  relativeHumidity2m('relative_humidity_2m'),
  dewPoint2m('dew_point_2m'),
  apparentTemperature('apparent_temperature'),
  precipitation('precipitation'),
  rain('rain'),
  snowfall('snowfall'),
  snowfallHeight('snowfall_height'),
  freezingLevelHeight('freezing_level_height'),
  sunshineDuration('sunshine_duration'),
  weatherCode('weather_code'),
  windSpeed10m('wind_speed_10m'),
  windSpeed80m('wind_speed_80m'),
  windDirection10m('wind_direction_10m'),
  windDirection80m('wind_direction_80m'),
  windGusts10m('wind_gusts_10m'),
  visibility('visibility'),
  cape('cape'),
  lightningPotential('lightning_potential'),
  isDay('is_day'),
  hail('hail'),
  shortwaveRadiation('shortwave_radiation'),
  directRadiation('direct_radiation'),
  diffuseRadiation('diffuse_radiation'),
  directNormalIrradiance('direct_normal_irradiance'),
  globalTiltedIrradiance('global_tilted_irradiance'),
  shortwaveRadiationInstant('shortwave_radiation_instant'),
  directRadiationInstant('direct_radiation_instant'),
  diffuseRadiationInstant('diffuse_radiation_instant'),
  directNormalIrradianceInstant('direct_normal_irradiance_instant'),
  globalTiltedIrradianceInstant('global_tilted_irradiance_instant');

  const Minutely15Param(this.value);

  @override
  final String value;
}
