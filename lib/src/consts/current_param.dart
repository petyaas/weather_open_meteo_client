import 'api_param.dart';

/// Weather variables available for the current conditions block.
///
/// Pass these to `OpenMeteoApi.getWeatherByCoordinate(current: ...)`. The
/// matching values come back on `Weather.current`.
enum CurrentParam implements ApiParam {
  temperature2m('temperature_2m'),
  relativeHumidity2m('relative_humidity_2m'),
  apparentTemperature('apparent_temperature'),
  isDay('is_day'),
  precipitation('precipitation'),
  rain('rain'),
  showers('showers'),
  snowfall('snowfall'),
  weatherCode('weather_code'),
  cloudCover('cloud_cover'),
  pressureMsl('pressure_msl'),
  surfacePressure('surface_pressure'),
  windSpeed10m('wind_speed_10m'),
  windDirection10m('wind_direction_10m'),
  windGusts10m('wind_gusts_10m');

  const CurrentParam(this.value);

  /// The variable name as the Open-Meteo API expects it.
  @override
  final String value;
}
