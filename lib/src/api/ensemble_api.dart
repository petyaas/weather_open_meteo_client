import '../consts/api_consts.dart';
import '../model/ensemble_response.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

/// Client for the Open-Meteo [Ensemble API](https://open-meteo.com/en/docs/ensemble-api).
///
/// Runs each weather model many times with slightly perturbed initial
/// conditions, so the spread between members expresses forecast uncertainty.
/// No API key is required.
///
/// ```dart
/// final api = EnsembleApi();
/// final runs = await api.getEnsemble(
///   latitude: 52.52,
///   longitude: 13.41,
///   models: [EnsembleModel.iconSeamlessEps],
///   hourly: [EnsembleParam.temperature2m],
/// );
///
/// final hourly = runs.hourly!;
/// print(hourly.memberCount(EnsembleParam.temperature2m));  // e.g. 40
/// print(hourly.member(EnsembleParam.temperature2m, 1)?.first);
/// api.close();
/// ```
class EnsembleApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned http client and
  /// pointed at another server with `baseUri`. Pass `userAgent` to name your
  /// app (see [OpenMeteoClient.new]).
  EnsembleApi({super.httpClient, super.baseUri, super.userAgent});

  /// Fetches ensemble forecasts for a WGS84 coordinate.
  ///
  /// [models] is required — unlike the other endpoints there is no automatic
  /// selection, and each model brings its own number of members.
  ///
  /// Throws [EnsembleRequestFailure] if the API rejects the request, and
  /// [EnsembleResponseFailure] if the response cannot be parsed.
  Future<EnsembleResponse> getEnsemble({
    required double latitude,
    required double longitude,

    /// Ensemble models to run. At least one is required.
    required List<EnsembleModel> models,

    /// Variables to return at hourly resolution.
    List<EnsembleParam> hourly = const [],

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

    /// First day of an explicit interval.
    DateTime? startDate,

    /// Last day of an explicit interval.
    DateTime? endDate,

    /// Elevation used for downscaling, overriding the 90 m DEM.
    double? elevation,

    /// How a coordinate is matched to a grid cell. Defaults to land.
    CellSelection? cellSelection,
  }) async {
    final request = endpoint(Endpoints.ensembleHost, Endpoints.ensemblePath, {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'models': OpenMeteoClient.joinValues(models),
      if (hourly.isNotEmpty) 'hourly': OpenMeteoClient.joinValues(hourly),
      if (temperatureUnit != null) 'temperature_unit': temperatureUnit.value,
      if (windSpeedUnit != null) 'wind_speed_unit': windSpeedUnit.value,
      if (precipitationUnit != null)
        'precipitation_unit': precipitationUnit.value,
      if (timeFormat != null) 'timeformat': timeFormat.value,
      'timezone': timezone,
      if (pastDays != null) 'past_days': pastDays.toString(),
      if (forecastDays != null) 'forecast_days': forecastDays.toString(),
      if (startDate != null)
        'start_date': OpenMeteoClient.formatDate(startDate),
      if (endDate != null) 'end_date': OpenMeteoClient.formatDate(endDate),
      if (elevation != null) 'elevation': elevation.toString(),
      if (cellSelection != null) 'cell_selection': cellSelection.value,
    });

    final json = await getJson(
      request,
      onError: (reason) => EnsembleRequestFailure(reason, uri: request),
    );

    try {
      return EnsembleResponse.fromJson(json);
    } on Object catch (error) {
      throw EnsembleResponseFailure('$error', uri: request);
    }
  }
}
