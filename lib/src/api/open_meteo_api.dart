import 'dart:convert';

import 'package:http/http.dart' as http;

import '../consts/api_consts.dart';
import '../model/models.dart';
import 'exceptions.dart';

/// Client for the free [Open-Meteo](https://open-meteo.com) API.
///
/// No API key is required. Create one instance and reuse it; pass an
/// [http.Client] to share a connection pool or to stub the network in tests,
/// and call [close] when done.
///
/// ```dart
/// final api = OpenMeteoApi();
/// final weather = await api.getWeatherByCityName('London');
/// print(weather.current?.temperature2m);
/// api.close();
/// ```
class OpenMeteoApi {
  /// Creates a client, optionally backed by a caller-owned [httpClient].
  OpenMeteoApi({http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client(),
      _ownsClient = httpClient == null;

  final http.Client _httpClient;
  final bool _ownsClient;

  /// Current conditions requested by [getWeatherByCityName].
  static const List<CurrentParam> _defaultCurrent = [
    CurrentParam.temperature2m,
    CurrentParam.relativeHumidity2m,
    CurrentParam.apparentTemperature,
    CurrentParam.isDay,
    CurrentParam.precipitation,
    CurrentParam.weatherCode,
    CurrentParam.cloudCover,
    CurrentParam.windSpeed10m,
    CurrentParam.windDirection10m,
  ];

  /// Fetches the forecast for a WGS84 coordinate.
  ///
  /// At least one of [current], [hourly] or [daily] should be given, otherwise
  /// the response carries only metadata. [timezone] accepts any IANA name —
  /// see [Timezone] for common ones — and defaults to [Timezone.auto], which
  /// resolves the coordinate to its local zone.
  ///
  /// [startDate] and [endDate] select an explicit interval and may not be
  /// combined with [forecastDays] or [pastDays].
  ///
  /// Throws [WeatherRequestFailure] if the API rejects the request, and
  /// [WeatherResponseFailure] if the response cannot be parsed.
  Future<Weather> getWeatherByCoordinate({
    required double latitude,
    required double longitude,

    /// Current conditions to return.
    List<CurrentParam> current = const [],

    /// Weather variables to return at hourly resolution.
    List<HourlyParam> hourly = const [],

    /// Weather variable aggregations to return at daily resolution.
    List<DailyParam> daily = const [],

    /// Unit of every temperature in the response. Defaults to celsius.
    TemperatureUnit? temperatureUnit,

    /// Unit of every wind speed in the response. Defaults to km/h.
    WindSpeedUnit? windSpeedUnit,

    /// Unit of every precipitation amount in the response. Defaults to mm.
    PrecipitationUnit? precipitationUnit,

    /// Format of every timestamp in the response. Defaults to ISO8601.
    TimeFormat? timeFormat,

    /// IANA time zone the response is expressed in. Defaults to [Timezone.auto].
    String timezone = Timezone.auto,

    /// Number of past days to include, in addition to the forecast.
    int? pastDays,

    /// Number of forecast days to return, 0 to 16. Defaults to 7.
    int? forecastDays,

    /// First day of an explicit interval, as an ISO8601 date.
    DateTime? startDate,

    /// Last day of an explicit interval, as an ISO8601 date.
    DateTime? endDate,

    /// Weather models to use instead of the automatic selection.
    List<String> models = const [],

    /// How a coordinate is matched to a grid cell. Defaults to land.
    CellSelection? cellSelection,
  }) async {
    final request = Uri.https(Endpoints.forecastHost, Endpoints.forecastPath, {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      if (current.isNotEmpty) 'current': current.map((e) => e.value).join(','),
      if (hourly.isNotEmpty) 'hourly': hourly.map((e) => e.value).join(','),
      if (daily.isNotEmpty) 'daily': daily.map((e) => e.value).join(','),
      if (temperatureUnit != null) 'temperature_unit': temperatureUnit.value,
      if (windSpeedUnit != null) 'wind_speed_unit': windSpeedUnit.value,
      if (precipitationUnit != null)
        'precipitation_unit': precipitationUnit.value,
      if (timeFormat != null) 'timeformat': timeFormat.value,
      'timezone': timezone,
      if (pastDays != null) 'past_days': pastDays.toString(),
      if (forecastDays != null) 'forecast_days': forecastDays.toString(),
      if (startDate != null) 'start_date': _formatDate(startDate),
      if (endDate != null) 'end_date': _formatDate(endDate),
      if (models.isNotEmpty) 'models': models.join(','),
      if (cellSelection != null) 'cell_selection': cellSelection.value,
    });

    final json = await _getJson(
      request,
      onError: (body) => WeatherRequestFailure(_reason(body), uri: request),
    );

    try {
      return Weather.fromJson(json);
    } on Object catch (error) {
      throw WeatherResponseFailure('$error', uri: request);
    }
  }

  /// Fetches the current conditions for the best match of a place name.
  ///
  /// Geocodes [query] with [searchLocations] and forecasts for the first
  /// result. Any extra arguments are forwarded to [getWeatherByCoordinate];
  /// when none of [current], [hourly] or [daily] is given, a useful set of
  /// current conditions is requested.
  ///
  /// Throws [LocationNotFoundFailure] if the place is unknown.
  Future<Weather> getWeatherByCityName(
    String query, {
    List<CurrentParam> current = const [],
    List<HourlyParam> hourly = const [],
    List<DailyParam> daily = const [],
    TemperatureUnit? temperatureUnit,
    WindSpeedUnit? windSpeedUnit,
    PrecipitationUnit? precipitationUnit,
    TimeFormat? timeFormat,
    String timezone = Timezone.auto,
    int? pastDays,
    int? forecastDays,
    CellSelection? cellSelection,
  }) async {
    final location = await findLocation(query);
    final nothingRequested = current.isEmpty && hourly.isEmpty && daily.isEmpty;

    return getWeatherByCoordinate(
      latitude: location.latitude,
      longitude: location.longitude,
      current: nothingRequested ? _defaultCurrent : current,
      hourly: hourly,
      daily: daily,
      temperatureUnit: temperatureUnit,
      windSpeedUnit: windSpeedUnit,
      precipitationUnit: precipitationUnit,
      timeFormat: timeFormat,
      timezone: timezone,
      pastDays: pastDays,
      forecastDays: forecastDays,
      cellSelection: cellSelection,
    );
  }

  /// Returns the best match for a place name.
  ///
  /// Throws [LocationNotFoundFailure] if nothing matches [query].
  Future<Location> findLocation(String query, {String? language}) async {
    final results = await searchLocations(query, count: 1, language: language);
    if (results.isEmpty) throw LocationNotFoundFailure(query);
    return results.first;
  }

  /// Searches the geocoding API for places matching [query].
  ///
  /// Returns up to [count] results, best match first, or an empty list if
  /// nothing matches. [language] is an ISO 639-1 code selecting the language
  /// of the returned names.
  ///
  /// Throws [LocationRequestFailure] if the API rejects the request.
  Future<List<Location>> searchLocations(
    String query, {
    int count = 10,
    String? language,
  }) async {
    final request =
        Uri.https(Endpoints.geocodingHost, Endpoints.geocodingPath, {
          'name': query,
          'count': count.toString(),
          if (language != null) 'language': language,
          'format': 'json',
        });

    final json = await _getJson(
      request,
      onError: (body) => LocationRequestFailure(_reason(body), uri: request),
    );

    final results = json['results'];
    if (results is! List) return const [];

    try {
      return [
        for (final result in results)
          Location.fromJson(result as Map<String, dynamic>),
      ];
    } on Object catch (error) {
      throw LocationRequestFailure('$error', uri: request);
    }
  }

  /// Closes the underlying [http.Client].
  ///
  /// A client passed to the constructor is left open — whoever created it owns
  /// its lifetime.
  void close() {
    if (_ownsClient) _httpClient.close();
  }

  /// Performs the request and decodes a JSON object, mapping transport and
  /// status failures onto [onError].
  Future<Map<String, dynamic>> _getJson(
    Uri uri, {
    required Exception Function(String body) onError,
  }) async {
    final http.Response response;
    try {
      response = await _httpClient.get(uri);
    } on Object catch (error) {
      throw onError('$error');
    }

    if (response.statusCode != 200) throw onError(response.body);

    final Object? decoded;
    try {
      decoded = jsonDecode(response.body);
    } on FormatException catch (error) {
      throw onError(error.message);
    }

    if (decoded is! Map<String, dynamic>) {
      throw onError('Expected a JSON object, got ${decoded.runtimeType}');
    }
    return decoded;
  }

  /// Pulls Open-Meteo's `reason` out of an error body, falling back to the
  /// raw body when it is not the documented error shape.
  static String _reason(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map && decoded['reason'] is String) {
        return decoded['reason'] as String;
      }
    } on FormatException {
      // Not JSON; fall through to the raw body.
    }
    return body;
  }

  /// Formats a date as the ISO8601 calendar date the API expects.
  static String _formatDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
