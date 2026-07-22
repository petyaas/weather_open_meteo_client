/// Hosts and paths of the Open-Meteo endpoints this package talks to.
///
/// Both APIs are free for non-commercial use and need no API key.
abstract final class Endpoints {
  /// Host serving weather forecasts.
  static const String forecastHost = 'api.open-meteo.com';

  /// Path of the forecast endpoint on [forecastHost].
  static const String forecastPath = '/v1/forecast';

  /// Host serving the geocoding (city name lookup) API.
  static const String geocodingHost = 'geocoding-api.open-meteo.com';

  /// Path of the search endpoint on [geocodingHost].
  static const String geocodingPath = '/v1/search';
}
