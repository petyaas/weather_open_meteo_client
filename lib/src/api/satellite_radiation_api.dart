import '../consts/api_consts.dart';
import '../model/satellite_response.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

/// Client for the Open-Meteo [Satellite Radiation API](https://open-meteo.com/en/docs/satellite-radiation-api).
///
/// Solar irradiance derived from geostationary satellites. No API key is required.
///
/// ```dart
/// final api = SatelliteRadiationApi();
/// final sun = await api.getSatelliteRadiation(
///   latitude: 52.52,
///   longitude: 13.41,
///   hourly: [SatelliteHourlyParam.shortwaveRadiation],
/// );
/// api.close();
/// ```
class SatelliteRadiationApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned http client and
  /// pointed at another server with `baseUri`. Pass `userAgent` to name your
  /// app (see [OpenMeteoClient.new]).
  SatelliteRadiationApi({super.httpClient, super.baseUri, super.userAgent});

  /// Fetches solar irradiance derived from geostationary satellites.
  ///
  /// Throws [SatelliteRadiationRequestFailure] if the API rejects the
  /// request, and [SatelliteRadiationResponseFailure] if the response
  /// cannot be parsed.
  Future<SatelliteResponse> getSatelliteRadiation({
    required double latitude,
    required double longitude,

    /// Variables to return at hourly resolution.
    List<SatelliteHourlyParam> hourly = const [],

    /// Aggregations to return at daily resolution.
    List<SatelliteDailyParam> daily = const [],

    /// Models to use instead of the automatic selection.
    List<SatelliteModel> models = const [],

    /// Panel tilt in degrees, 0 to 90, for tilted irradiance.
    double? tilt,

    /// Panel azimuth in degrees; 0 is south, -90 east, 90 west.
    double? azimuth,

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
    final request = endpoint(Endpoints.satelliteHost, Endpoints.satellitePath, {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      if (hourly.isNotEmpty) 'hourly': OpenMeteoClient.joinValues(hourly),
      if (daily.isNotEmpty) 'daily': OpenMeteoClient.joinValues(daily),
      if (models.isNotEmpty) 'models': OpenMeteoClient.joinValues(models),
      if (tilt != null) 'tilt': tilt.toString(),
      if (azimuth != null) 'azimuth': azimuth.toString(),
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
      onError:
          (reason) => SatelliteRadiationRequestFailure(reason, uri: request),
    );

    try {
      return SatelliteResponse.fromJson(json);
    } on Object catch (error) {
      throw SatelliteRadiationResponseFailure('$error', uri: request);
    }
  }
}
