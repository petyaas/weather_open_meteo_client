import '../consts/api_consts.dart';
import '../model/climate_response.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

/// Client for the Open-Meteo [Climate Change API](https://open-meteo.com/en/docs/climate-api).
///
/// Downscaled CMIP6 climate projections through to 2050 and beyond. No API key is required.
///
/// ```dart
/// final api = ClimateApi();
/// final climate = await api.getClimate(
///   latitude: 52.52,
///   longitude: 13.41,
///   startDate: DateTime(2050, 1, 1),
///   endDate: DateTime(2050, 12, 31),
///   models: [ClimateModel.mriAgcm32S],
///   daily: [ClimateParam.temperature2mMax],
/// );
/// api.close();
/// ```
class ClimateApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned http client and
  /// pointed at another server with `baseUri`. Pass `userAgent` to name your
  /// app (see [OpenMeteoClient.new]).
  ClimateApi({super.httpClient, super.baseUri, super.userAgent});

  /// Fetches downscaled CMIP6 climate projections through to 2050 and beyond.
  ///
  /// Throws [ClimateRequestFailure] if the API rejects the
  /// request, and [ClimateResponseFailure] if the response
  /// cannot be parsed.
  Future<ClimateResponse> getClimate({
    required double latitude,
    required double longitude,

    /// First day of the interval to return.
    required DateTime startDate,

    /// Last day of the interval to return.
    required DateTime endDate,

    /// Models to return data for.
    required List<ClimateModel> models,

    /// Aggregations to return at daily resolution.
    List<ClimateParam> daily = const [],

    /// Unit of every temperature in the response. Defaults to celsius.
    TemperatureUnit? temperatureUnit,

    /// Unit of every wind speed in the response. Defaults to km/h.
    WindSpeedUnit? windSpeedUnit,

    /// Unit of every precipitation amount. Defaults to mm.
    PrecipitationUnit? precipitationUnit,

    /// Format of every timestamp in the response. Defaults to ISO8601.
    TimeFormat? timeFormat,

    /// Return raw model output instead of statistically downscaled data.
    bool? disableBiasCorrection,

    /// How a coordinate is matched to a grid cell. Defaults to land.
    CellSelection? cellSelection,
  }) async {
    final request = endpoint(Endpoints.climateHost, Endpoints.climatePath, {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'start_date': OpenMeteoClient.formatDate(startDate),
      'end_date': OpenMeteoClient.formatDate(endDate),
      'models': OpenMeteoClient.joinValues(models),
      if (daily.isNotEmpty) 'daily': OpenMeteoClient.joinValues(daily),
      if (temperatureUnit != null) 'temperature_unit': temperatureUnit.value,
      if (windSpeedUnit != null) 'wind_speed_unit': windSpeedUnit.value,
      if (precipitationUnit != null)
        'precipitation_unit': precipitationUnit.value,
      if (timeFormat != null) 'timeformat': timeFormat.value,
      if (disableBiasCorrection != null)
        'disable_bias_correction': disableBiasCorrection.toString(),
      if (cellSelection != null) 'cell_selection': cellSelection.value,
    });

    final json = await getJson(
      request,
      onError: (reason) => ClimateRequestFailure(reason, uri: request),
    );

    try {
      return ClimateResponse.fromJson(json);
    } on Object catch (error) {
      throw ClimateResponseFailure('$error', uri: request);
    }
  }
}
