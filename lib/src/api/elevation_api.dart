import '../consts/api_consts.dart';
import 'exceptions.dart';
import 'open_meteo_client.dart';

/// Client for the Open-Meteo [Elevation API](https://open-meteo.com/en/docs/elevation-api).
///
/// Returns the terrain elevation of a coordinate from the Copernicus DEM at
/// 90 m resolution. No API key is required.
///
/// ```dart
/// final api = ElevationApi();
/// print(await api.getElevation(latitude: 52.52, longitude: 13.41));  // 38.0
/// api.close();
/// ```
class ElevationApi extends OpenMeteoClient {
  /// Creates a client, optionally backed by a caller-owned http client and
  /// pointed at another server with `baseUri`. Pass `userAgent` to name your
  /// app (see [OpenMeteoClient.new]).
  ElevationApi({super.httpClient, super.baseUri, super.userAgent});

  /// Returns the elevation of a single coordinate, in metres above sea level.
  ///
  /// Throws [ElevationRequestFailure] if the API rejects the request.
  Future<double> getElevation({
    required double latitude,
    required double longitude,
  }) async {
    final elevations = await getElevations(
      coordinates: [(latitude: latitude, longitude: longitude)],
    );
    return elevations.single;
  }

  /// Returns the elevation of up to 100 coordinates at once, in metres above
  /// sea level and in the order given.
  ///
  /// Throws [ElevationRequestFailure] if the API rejects the request, and
  /// [ElevationResponseFailure] if the response cannot be parsed.
  Future<List<double>> getElevations({
    required List<({double latitude, double longitude})> coordinates,
  }) async {
    if (coordinates.isEmpty) return const [];

    final request = endpoint(Endpoints.forecastHost, Endpoints.elevationPath, {
      'latitude': coordinates.map((e) => e.latitude).join(','),
      'longitude': coordinates.map((e) => e.longitude).join(','),
    });

    final json = await getJson(
      request,
      onError: (reason) => ElevationRequestFailure(reason, uri: request),
    );

    final elevation = json['elevation'];
    if (elevation is! List) {
      throw ElevationResponseFailure(
        'Expected an elevation array, got ${elevation.runtimeType}',
        uri: request,
      );
    }

    return [for (final value in elevation) (value as num).toDouble()];
  }
}
