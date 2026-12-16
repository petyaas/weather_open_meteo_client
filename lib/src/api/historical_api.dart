import '../consts/api_consts.dart';
import '../model/historical_response.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

/// Client for the Open-Meteo [Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api).
///
/// ERA5 and friends: reanalysis data back to 1940. No API key is required.
///
/// ```dart
/// final api = HistoricalApi();
/// final past = await api.getHistorical(
///   latitude: 52.52,
///   longitude: 13.41,
///   startDate: DateTime(2020, 1, 1),
///   endDate: DateTime(2020, 12, 31),
///   daily: [HistoricalDailyParam.temperature2mMax],
/// );
/// api.close();
/// ```
class HistoricalApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned http client and
  /// pointed at another server with `baseUri`. Pass `userAgent` to name your
  /// app (see [OpenMeteoClient.new]).
  HistoricalApi({super.httpClient, super.baseUri, super.userAgent});

  /// Fetches eRA5 and friends: reanalysis data back to 1940.
  ///
  /// Throws [HistoricalRequestFailure] if the API rejects the
  /// request, and [HistoricalResponseFailure] if the response
  /// cannot be parsed.
  Future<HistoricalResponse> getHistorical({
    required double latitude,
    required double longitude,

    /// First day of the interval to return.
    required DateTime startDate,

    /// Last day of the interval to return.
    required DateTime endDate,

    /// Variables to return at hourly resolution.
    List<HistoricalHourlyParam> hourly = const [],

    /// Aggregations to return at daily resolution.
    List<HistoricalDailyParam> daily = const [],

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

    /// Elevation used for downscaling, overriding the 90 m DEM.
    double? elevationOverride,

    /// How a coordinate is matched to a grid cell. Defaults to land.
    CellSelection? cellSelection,
  }) async {
    final request = endpoint(Endpoints.archiveHost, Endpoints.archivePath, {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'start_date': OpenMeteoClient.formatDate(startDate),
      'end_date': OpenMeteoClient.formatDate(endDate),
      if (hourly.isNotEmpty) 'hourly': OpenMeteoClient.joinValues(hourly),
      if (daily.isNotEmpty) 'daily': OpenMeteoClient.joinValues(daily),
      if (temperatureUnit != null) 'temperature_unit': temperatureUnit.value,
      if (windSpeedUnit != null) 'wind_speed_unit': windSpeedUnit.value,
      if (precipitationUnit != null)
        'precipitation_unit': precipitationUnit.value,
      if (timeFormat != null) 'timeformat': timeFormat.value,
      'timezone': timezone,
      if (elevationOverride != null) 'elevation': elevationOverride.toString(),
      if (cellSelection != null) 'cell_selection': cellSelection.value,
    });

    final json = await getJson(
      request,
      onError: (reason) => HistoricalRequestFailure(reason, uri: request),
    );

    try {
      return HistoricalResponse.fromJson(json);
    } on Object catch (error) {
      throw HistoricalResponseFailure('$error', uri: request);
    }
  }
}
