import '../consts/api_consts.dart';
import '../model/air_quality_response.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

/// Client for the Open-Meteo [Air Quality API](https://open-meteo.com/en/docs/air-quality-api).
///
/// Pollutants, pollen and the European and US air quality indices. No API key
/// is required.
///
/// ```dart
/// final api = AirQualityApi();
/// final air = await api.getAirQuality(
///   latitude: 52.52,
///   longitude: 13.41,
///   current: [AirQualityParam.europeanAqi, AirQualityParam.pm25],
/// );
/// print(air.current?.europeanAqi);
/// api.close();
/// ```
class AirQualityApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned http client and
  /// pointed at another server with `baseUri`. Pass `userAgent` to name your
  /// app (see [OpenMeteoClient.new]).
  AirQualityApi({super.httpClient, super.baseUri, super.userAgent});

  /// Fetches air quality for a WGS84 coordinate.
  ///
  /// At least one of [current] or [hourly] should be given, otherwise the
  /// response carries only metadata.
  ///
  /// Throws [AirQualityRequestFailure] if the API rejects the request, and
  /// [AirQualityResponseFailure] if the response cannot be parsed.
  Future<AirQualityResponse> getAirQuality({
    required double latitude,
    required double longitude,

    /// Current pollutant levels to return.
    List<AirQualityParam> current = const [],

    /// Variables to return at hourly resolution.
    List<AirQualityParam> hourly = const [],

    /// Atmosphere model to use. Defaults to automatic selection.
    AirQualityDomain? domains,

    /// Format of every timestamp in the response. Defaults to ISO8601.
    TimeFormat? timeFormat,

    /// IANA time zone the response is expressed in. Defaults to [Timezone.auto].
    String timezone = Timezone.auto,

    /// Number of past days to include, in addition to the forecast.
    int? pastDays,

    /// Number of forecast days to return, up to 7. Defaults to 5.
    int? forecastDays,

    /// First day of an explicit interval.
    DateTime? startDate,

    /// Last day of an explicit interval.
    DateTime? endDate,

    /// How a coordinate is matched to a grid cell. Defaults to land.
    CellSelection? cellSelection,
  }) async {
    final request = endpoint(
      Endpoints.airQualityHost,
      Endpoints.airQualityPath,
      {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        if (current.isNotEmpty) 'current': OpenMeteoClient.joinValues(current),
        if (hourly.isNotEmpty) 'hourly': OpenMeteoClient.joinValues(hourly),
        if (domains != null) 'domains': domains.value,
        if (timeFormat != null) 'timeformat': timeFormat.value,
        'timezone': timezone,
        if (pastDays != null) 'past_days': pastDays.toString(),
        if (forecastDays != null) 'forecast_days': forecastDays.toString(),
        if (startDate != null)
          'start_date': OpenMeteoClient.formatDate(startDate),
        if (endDate != null) 'end_date': OpenMeteoClient.formatDate(endDate),
        if (cellSelection != null) 'cell_selection': cellSelection.value,
      },
    );

    final json = await getJson(
      request,
      onError: (reason) => AirQualityRequestFailure(reason, uri: request),
    );

    try {
      return AirQualityResponse.fromJson(json);
    } on Object catch (error) {
      throw AirQualityResponseFailure('$error', uri: request);
    }
  }
}
