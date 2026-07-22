/// Base class for every failure thrown by this package.
sealed class OpenMeteoException implements Exception {
  const OpenMeteoException(this.message, {this.uri});

  /// Human-readable reason, taken from the API's `reason` field when present.
  final String message;

  /// Request that failed, when the failure happened during one.
  final Uri? uri;

  @override
  String toString() => '$runtimeType: $message';
}

/// Thrown when a forecast request fails or is rejected by the API.
class WeatherRequestFailure extends OpenMeteoException {
  const WeatherRequestFailure(super.message, {super.uri});
}

/// Thrown when a forecast response cannot be parsed into a `Weather`.
///
/// This normally means the API changed shape — please report it.
class WeatherResponseFailure extends OpenMeteoException {
  const WeatherResponseFailure(super.message, {super.uri});
}

/// Thrown when a geocoding request fails or is rejected by the API.
class LocationRequestFailure extends OpenMeteoException {
  const LocationRequestFailure(super.message, {super.uri});
}

/// Thrown when no place matches the given query.
class LocationNotFoundFailure extends OpenMeteoException {
  const LocationNotFoundFailure(this.query)
    : super('No location found for "$query"');

  /// Query that matched nothing.
  final String query;
}

/// Thrown when an air quality request fails or is rejected by the API.
class AirQualityRequestFailure extends OpenMeteoException {
  const AirQualityRequestFailure(super.message, {super.uri});
}

/// Thrown when an air quality response cannot be parsed.
///
/// This normally means the API changed shape — please report it.
class AirQualityResponseFailure extends OpenMeteoException {
  const AirQualityResponseFailure(super.message, {super.uri});
}

/// Thrown when a marine forecast request fails or is rejected by the API.
class MarineRequestFailure extends OpenMeteoException {
  const MarineRequestFailure(super.message, {super.uri});
}

/// Thrown when a marine forecast response cannot be parsed.
///
/// This normally means the API changed shape — please report it.
class MarineResponseFailure extends OpenMeteoException {
  const MarineResponseFailure(super.message, {super.uri});
}

/// Thrown when a river discharge request fails or is rejected by the API.
class FloodRequestFailure extends OpenMeteoException {
  const FloodRequestFailure(super.message, {super.uri});
}

/// Thrown when a river discharge response cannot be parsed.
///
/// This normally means the API changed shape — please report it.
class FloodResponseFailure extends OpenMeteoException {
  const FloodResponseFailure(super.message, {super.uri});
}

/// Thrown when a climate projection request fails or is rejected by the API.
class ClimateRequestFailure extends OpenMeteoException {
  const ClimateRequestFailure(super.message, {super.uri});
}

/// Thrown when a climate projection response cannot be parsed.
///
/// This normally means the API changed shape — please report it.
class ClimateResponseFailure extends OpenMeteoException {
  const ClimateResponseFailure(super.message, {super.uri});
}

/// Thrown when a satellite radiation request fails or is rejected by the API.
class SatelliteRadiationRequestFailure extends OpenMeteoException {
  const SatelliteRadiationRequestFailure(super.message, {super.uri});
}

/// Thrown when a satellite radiation response cannot be parsed.
///
/// This normally means the API changed shape — please report it.
class SatelliteRadiationResponseFailure extends OpenMeteoException {
  const SatelliteRadiationResponseFailure(super.message, {super.uri});
}

/// Thrown when an ensemble forecast request fails or is rejected by the API.
class EnsembleRequestFailure extends OpenMeteoException {
  const EnsembleRequestFailure(super.message, {super.uri});
}

/// Thrown when an ensemble forecast response cannot be parsed.
///
/// This normally means the API changed shape — please report it.
class EnsembleResponseFailure extends OpenMeteoException {
  const EnsembleResponseFailure(super.message, {super.uri});
}

/// Thrown when a seasonal forecast request fails or is rejected by the API.
class SeasonalRequestFailure extends OpenMeteoException {
  const SeasonalRequestFailure(super.message, {super.uri});
}

/// Thrown when a seasonal forecast response cannot be parsed.
///
/// This normally means the API changed shape — please report it.
class SeasonalResponseFailure extends OpenMeteoException {
  const SeasonalResponseFailure(super.message, {super.uri});
}

/// Thrown when a historical weather request fails or is rejected by the API.
class HistoricalRequestFailure extends OpenMeteoException {
  const HistoricalRequestFailure(super.message, {super.uri});
}

/// Thrown when a historical weather response cannot be parsed.
///
/// This normally means the API changed shape — please report it.
class HistoricalResponseFailure extends OpenMeteoException {
  const HistoricalResponseFailure(super.message, {super.uri});
}

/// Thrown when an elevation request fails or is rejected by the API.
class ElevationRequestFailure extends OpenMeteoException {
  const ElevationRequestFailure(super.message, {super.uri});
}

/// Thrown when an elevation response cannot be parsed.
///
/// This normally means the API changed shape — please report it.
class ElevationResponseFailure extends OpenMeteoException {
  const ElevationResponseFailure(super.message, {super.uri});
}
