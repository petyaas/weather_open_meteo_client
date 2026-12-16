import '../consts/api_consts.dart';
import '../model/marine_response.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

/// Client for the Open-Meteo [Marine Weather API](https://open-meteo.com/en/docs/marine-weather-api).
///
/// Wave height, swell, sea surface temperature and ocean currents. No API key is required.
///
/// ```dart
/// final api = MarineApi();
/// final sea = await api.getMarine(
///   latitude: 54.54,
///   longitude: 8.0,
///   hourly: [MarineHourlyParam.waveHeight],
/// );
/// print(sea.hourly?.waveHeight?.first);
/// api.close();
/// ```
class MarineApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned http client and
  /// pointed at another server with `baseUri`. Pass `userAgent` to name your
  /// app (see [OpenMeteoClient.new]).
  MarineApi({super.httpClient, super.baseUri, super.userAgent});

  /// Fetches wave height, swell, sea surface temperature and ocean currents.
  ///
  /// Throws [MarineRequestFailure] if the API rejects the
  /// request, and [MarineResponseFailure] if the response
  /// cannot be parsed.
  Future<MarineResponse> getMarine({
    required double latitude,
    required double longitude,

    /// Current sea state to return.
    List<MarineHourlyParam> current = const [],

    /// Variables to return at hourly resolution.
    List<MarineHourlyParam> hourly = const [],

    /// Aggregations to return at daily resolution.
    List<MarineDailyParam> daily = const [],

    /// Unit of every wave height in the response. Defaults to metric.
    LengthUnit? lengthUnit,

    /// Format of every timestamp in the response. Defaults to ISO8601.
    TimeFormat? timeFormat,

    /// IANA time zone the response is expressed in. Defaults to [Timezone.auto].
    String timezone = Timezone.auto,

    /// Number of past days to include, in addition to the forecast.
    int? pastDays,

    /// Number of forecast days to return.
    int? forecastDays,

    /// First day of an explicit interval.
    DateTime? startDate,

    /// Last day of an explicit interval.
    DateTime? endDate,

    /// How a coordinate is matched to a grid cell. Defaults to land.
    CellSelection? cellSelection,
  }) async {
    final request = endpoint(Endpoints.marineHost, Endpoints.marinePath, {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      if (current.isNotEmpty) 'current': OpenMeteoClient.joinValues(current),
      if (hourly.isNotEmpty) 'hourly': OpenMeteoClient.joinValues(hourly),
      if (daily.isNotEmpty) 'daily': OpenMeteoClient.joinValues(daily),
      if (lengthUnit != null) 'length_unit': lengthUnit.value,
      if (timeFormat != null) 'timeformat': timeFormat.value,
      'timezone': timezone,
      if (pastDays != null) 'past_days': pastDays.toString(),
      if (forecastDays != null) 'forecast_days': forecastDays.toString(),
      if (startDate != null)
        'start_date': OpenMeteoClient.formatDate(startDate),
      if (endDate != null) 'end_date': OpenMeteoClient.formatDate(endDate),
      if (cellSelection != null) 'cell_selection': cellSelection.value,
    });

    final json = await getJson(
      request,
      onError: (reason) => MarineRequestFailure(reason, uri: request),
    );

    try {
      return MarineResponse.fromJson(json);
    } on Object catch (error) {
      throw MarineResponseFailure('$error', uri: request);
    }
  }
}
