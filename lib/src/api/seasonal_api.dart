import '../consts/api_consts.dart';
import '../model/seasonal_response.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

/// Client for the Open-Meteo [Seasonal Forecast API](https://open-meteo.com/en/docs/seasonal-forecast-api).
///
/// Forecasts months ahead, as an ensemble of up to 51 members. No API key is
/// required.
///
/// ```dart
/// final api = SeasonalApi();
/// final season = await api.getSeasonal(
///   latitude: 52.52,
///   longitude: 13.41,
///   daily: [SeasonalParam.temperature2mMax],
/// );
///
/// final daily = season.daily!;
/// print(daily(SeasonalParam.temperature2mMax)?.first);        // control run
/// print(daily.memberCount(SeasonalParam.temperature2mMax));   // e.g. 51
/// api.close();
/// ```
class SeasonalApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned http client and
  /// pointed at another server with `baseUri`. Pass `userAgent` to name your
  /// app (see [OpenMeteoClient.new]).
  SeasonalApi({super.httpClient, super.baseUri, super.userAgent});

  /// Fetches a seasonal forecast for a WGS84 coordinate.
  ///
  /// Only daily aggregations are available: the API documents a `six_hourly`
  /// block, but the parameter is silently ignored by the server.
  ///
  /// Throws [SeasonalRequestFailure] if the API rejects the request, and
  /// [SeasonalResponseFailure] if the response cannot be parsed.
  Future<SeasonalResponse> getSeasonal({
    required double latitude,
    required double longitude,

    /// Aggregations to return at daily resolution.
    List<SeasonalParam> daily = const [],

    /// Unit of every temperature in the response. Defaults to celsius.
    TemperatureUnit? temperatureUnit,

    /// Unit of every wind speed in the response. Defaults to km/h.
    WindSpeedUnit? windSpeedUnit,

    /// Unit of every precipitation amount. Defaults to mm.
    PrecipitationUnit? precipitationUnit,

    /// Format of every timestamp in the response. Defaults to ISO8601.
    TimeFormat? timeFormat,

    /// IANA time zone the response is expressed in. Defaults to [Timezone.auto].
    String timezone = Timezone.auto,

    /// Number of past days to include, in addition to the forecast.
    int? pastDays,

    /// Number of forecast days to return.
    int? forecastDays,
  }) async {
    final request = endpoint(Endpoints.seasonalHost, Endpoints.seasonalPath, {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      if (daily.isNotEmpty) 'daily': OpenMeteoClient.joinValues(daily),
      if (temperatureUnit != null) 'temperature_unit': temperatureUnit.value,
      if (windSpeedUnit != null) 'wind_speed_unit': windSpeedUnit.value,
      if (precipitationUnit != null)
        'precipitation_unit': precipitationUnit.value,
      if (timeFormat != null) 'timeformat': timeFormat.value,
      'timezone': timezone,
      if (pastDays != null) 'past_days': pastDays.toString(),
      if (forecastDays != null) 'forecast_days': forecastDays.toString(),
    });

    final json = await getJson(
      request,
      onError: (reason) => SeasonalRequestFailure(reason, uri: request),
    );

    try {
      return SeasonalResponse.fromJson(json);
    } on Object catch (error) {
      throw SeasonalResponseFailure('$error', uri: request);
    }
  }
}
