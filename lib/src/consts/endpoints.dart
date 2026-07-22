/// Hosts and paths of the Open-Meteo endpoints this package talks to.
///
/// All of them are free for non-commercial use and need no API key.
abstract final class Endpoints {
  /// Host serving weather forecasts.
  static const String forecastHost = 'api.open-meteo.com';

  /// Path of the forecast endpoint on [forecastHost].
  static const String forecastPath = '/v1/forecast';

  /// Path of the elevation endpoint on [forecastHost].
  static const String elevationPath = '/v1/elevation';

  /// Host serving the geocoding (city name lookup) API.
  static const String geocodingHost = 'geocoding-api.open-meteo.com';

  /// Path of the search endpoint on [geocodingHost].
  static const String geocodingPath = '/v1/search';

  /// Host serving reanalysis data back to 1940.
  static const String archiveHost = 'archive-api.open-meteo.com';

  /// Path of the archive endpoint on [archiveHost].
  static const String archivePath = '/v1/archive';

  /// Host serving past runs of the forecast models.
  static const String historicalForecastHost =
      'historical-forecast-api.open-meteo.com';

  /// Path of the forecast endpoint on [historicalForecastHost].
  static const String historicalForecastPath = '/v1/forecast';

  /// Host serving pollutant, pollen and air quality index data.
  static const String airQualityHost = 'air-quality-api.open-meteo.com';

  /// Path of the air quality endpoint on [airQualityHost].
  static const String airQualityPath = '/v1/air-quality';

  /// Host serving wave, swell and ocean current forecasts.
  static const String marineHost = 'marine-api.open-meteo.com';

  /// Path of the marine endpoint on [marineHost].
  static const String marinePath = '/v1/marine';

  /// Host serving river discharge forecasts.
  static const String floodHost = 'flood-api.open-meteo.com';

  /// Path of the flood endpoint on [floodHost].
  static const String floodPath = '/v1/flood';

  /// Host serving downscaled climate projections.
  static const String climateHost = 'climate-api.open-meteo.com';

  /// Path of the climate endpoint on [climateHost].
  static const String climatePath = '/v1/climate';

  /// Host serving satellite-derived solar radiation.
  static const String satelliteHost = 'satellite-api.open-meteo.com';

  /// Path of the satellite endpoint on [satelliteHost].
  static const String satellitePath = '/v1/archive';

  /// Host serving ensemble forecasts.
  static const String ensembleHost = 'ensemble-api.open-meteo.com';

  /// Path of the ensemble endpoint on [ensembleHost].
  static const String ensemblePath = '/v1/ensemble';

  /// Host serving seasonal forecasts.
  static const String seasonalHost = 'seasonal-api.open-meteo.com';

  /// Path of the seasonal endpoint on [seasonalHost].
  static const String seasonalPath = '/v1/seasonal';
}
