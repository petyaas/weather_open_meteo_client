import 'package:http/http.dart' as http;

import '../consts/api_consts.dart';
import '../model/models.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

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
class OpenMeteoApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned [httpClient].
  ///
  /// [baseUri] sends forecast requests to another server, such as a
  /// self-hosted instance (see [OpenMeteoClient.new]). Geocoding is a separate
  /// service that a self-hosted forecast server does not include, so it keeps
  /// using the public geocoding API unless [geocodingBaseUri] is given too.
  OpenMeteoApi({
    super.httpClient,
    super.baseUri,
    super.userAgent,
    this.geocodingBaseUri,
  }) {
    OpenMeteoClient.checkBaseUri(geocodingBaseUri, 'geocodingBaseUri');
  }

  /// Server used for geocoding instead of the public Open-Meteo one, or `null`
  /// for the public one. Independent of [baseUri].
  final Uri? geocodingBaseUri;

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
  /// At least one of [current], [minutely15], [hourly] or [daily] should be
  /// given, otherwise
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

    /// Weather variables to return at 15-minute resolution.
    List<Minutely15Param> minutely15 = const [],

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

    /// Number of past 15-minute steps to include in [minutely15].
    int? pastMinutely15,

    /// Number of 15-minute steps to return in [minutely15], from now on.
    /// Narrows [minutely15] independently of [forecastDays].
    int? forecastMinutely15,

    /// First day of an explicit interval, as an ISO8601 date.
    DateTime? startDate,

    /// Last day of an explicit interval, as an ISO8601 date.
    DateTime? endDate,

    /// Weather models to use instead of the automatic selection.
    List<String> models = const [],

    /// How a coordinate is matched to a grid cell. Defaults to land.
    CellSelection? cellSelection,
  }) async {
    final request = endpoint(Endpoints.forecastHost, Endpoints.forecastPath, {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      if (current.isNotEmpty) 'current': current.map((e) => e.value).join(','),
      if (minutely15.isNotEmpty)
        'minutely_15': OpenMeteoClient.joinValues(minutely15),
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
      if (pastMinutely15 != null) 'past_minutely_15': pastMinutely15.toString(),
      if (forecastMinutely15 != null)
        'forecast_minutely_15': forecastMinutely15.toString(),
      if (startDate != null)
        'start_date': OpenMeteoClient.formatDate(startDate),
      if (endDate != null) 'end_date': OpenMeteoClient.formatDate(endDate),
      if (models.isNotEmpty) 'models': models.join(','),
      if (cellSelection != null) 'cell_selection': cellSelection.value,
    });

    final json = await getJson(
      request,
      onError: (body) => WeatherRequestFailure(body, uri: request),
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
  /// when none of [current], [minutely15], [hourly] or [daily] is given, a
  /// useful set of current conditions is requested.
  ///
  /// Throws [LocationNotFoundFailure] if the place is unknown.
  Future<Weather> getWeatherByCityName(
    String query, {
    List<CurrentParam> current = const [],
    List<Minutely15Param> minutely15 = const [],
    List<HourlyParam> hourly = const [],
    List<DailyParam> daily = const [],
    TemperatureUnit? temperatureUnit,
    WindSpeedUnit? windSpeedUnit,
    PrecipitationUnit? precipitationUnit,
    TimeFormat? timeFormat,
    String timezone = Timezone.auto,
    int? pastDays,
    int? forecastDays,
    int? pastMinutely15,
    int? forecastMinutely15,
    CellSelection? cellSelection,
  }) async {
    final location = await findLocation(query);
    final nothingRequested =
        current.isEmpty &&
        minutely15.isEmpty &&
        hourly.isEmpty &&
        daily.isEmpty;

    return getWeatherByCoordinate(
      latitude: location.latitude,
      longitude: location.longitude,
      current: nothingRequested ? _defaultCurrent : current,
      minutely15: minutely15,
      hourly: hourly,
      daily: daily,
      temperatureUnit: temperatureUnit,
      windSpeedUnit: windSpeedUnit,
      precipitationUnit: precipitationUnit,
      timeFormat: timeFormat,
      timezone: timezone,
      pastDays: pastDays,
      forecastDays: forecastDays,
      pastMinutely15: pastMinutely15,
      forecastMinutely15: forecastMinutely15,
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
    final request = OpenMeteoClient.resolve(
      geocodingBaseUri,
      Endpoints.geocodingHost,
      Endpoints.geocodingPath,
      {
        'name': query,
        'count': count.toString(),
        if (language != null) 'language': language,
        'format': 'json',
      },
    );

    final json = await getJson(
      request,
      onError: (body) => LocationRequestFailure(body, uri: request),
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
}
