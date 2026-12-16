import '../consts/api_consts.dart';
import '../model/flood_response.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

/// Client for the Open-Meteo [Flood API](https://open-meteo.com/en/docs/flood-api).
///
/// Daily river discharge from the GloFAS model, at 5 km resolution. No API key is required.
///
/// ```dart
/// final api = FloodApi();
/// final river = await api.getRiverDischarge(
///   latitude: 51.5,
///   longitude: -0.12,
///   daily: [FloodParam.riverDischarge],
/// );
/// print(river.daily?.riverDischarge?.first);
/// api.close();
/// ```
class FloodApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned http client and
  /// pointed at another server with `baseUri`. Pass `userAgent` to name your
  /// app (see [OpenMeteoClient.new]).
  FloodApi({super.httpClient, super.baseUri, super.userAgent});

  /// Fetches daily river discharge from the GloFAS model, at 5 km resolution.
  ///
  /// Throws [FloodRequestFailure] if the API rejects the
  /// request, and [FloodResponseFailure] if the response
  /// cannot be parsed.
  Future<FloodResponse> getRiverDischarge({
    required double latitude,
    required double longitude,

    /// Discharge variables to return.
    List<FloodParam> daily = const [],

    /// Return all ensemble members instead of only the mean.
    bool? ensembleMembers,

    /// Format of every timestamp in the response. Defaults to ISO8601.
    TimeFormat? timeFormat,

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
    final request = endpoint(Endpoints.floodHost, Endpoints.floodPath, {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      if (daily.isNotEmpty) 'daily': OpenMeteoClient.joinValues(daily),
      if (ensembleMembers != null) 'ensemble': ensembleMembers.toString(),
      if (timeFormat != null) 'timeformat': timeFormat.value,
      if (pastDays != null) 'past_days': pastDays.toString(),
      if (forecastDays != null) 'forecast_days': forecastDays.toString(),
      if (startDate != null)
        'start_date': OpenMeteoClient.formatDate(startDate),
      if (endDate != null) 'end_date': OpenMeteoClient.formatDate(endDate),
      if (cellSelection != null) 'cell_selection': cellSelection.value,
    });

    final json = await getJson(
      request,
      onError: (reason) => FloodRequestFailure(reason, uri: request),
    );

    try {
      return FloodResponse.fromJson(json);
    } on Object catch (error) {
      throw FloodResponseFailure('$error', uri: request);
    }
  }
}
