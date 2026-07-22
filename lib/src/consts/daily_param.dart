import 'api_param.dart';

/// Weather variable aggregations available at daily resolution.
///
/// Pass these to `OpenMeteoApi.getWeatherByCoordinate(daily: ...)`. The
/// matching values come back on `Weather.daily` under the same name.
enum DailyParam implements ApiParam {
  temperature2mMax('temperature_2m_max'),
  temperature2mMin('temperature_2m_min'),
  temperature2mMean('temperature_2m_mean'),
  apparentTemperatureMax('apparent_temperature_max'),
  apparentTemperatureMin('apparent_temperature_min'),
  apparentTemperatureMean('apparent_temperature_mean'),
  precipitationSum('precipitation_sum'),
  rainSum('rain_sum'),
  showersSum('showers_sum'),
  snowfallSum('snowfall_sum'),
  precipitationHours('precipitation_hours'),
  precipitationProbabilityMax('precipitation_probability_max'),
  precipitationProbabilityMin('precipitation_probability_min'),
  precipitationProbabilityMean('precipitation_probability_mean'),
  weatherCode('weather_code'),
  sunrise('sunrise'),
  sunset('sunset'),
  sunshineDuration('sunshine_duration'),
  daylightDuration('daylight_duration'),
  windSpeed10mMax('wind_speed_10m_max'),
  windGusts10mMax('wind_gusts_10m_max'),
  windDirection10mDominant('wind_direction_10m_dominant'),
  shortwaveRadiationSum('shortwave_radiation_sum'),
  et0FaoEvapotranspiration('et0_fao_evapotranspiration'),
  uvIndexMax('uv_index_max'),
  uvIndexClearSkyMax('uv_index_clear_sky_max');

  const DailyParam(this.value);

  /// The variable name as the Open-Meteo API expects it.
  @override
  final String value;
}
