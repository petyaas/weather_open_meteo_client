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
