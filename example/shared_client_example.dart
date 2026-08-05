import 'package:http/http.dart' as http;
import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

/// Sharing one HTTP client across several endpoints.
///
/// Each client creates its own [http.Client] unless you pass one. Passing a
/// shared client reuses a single connection pool across every endpoint, and
/// leaves its lifetime to you — `close()` on the API objects will not close a
/// client you supplied.
///
/// Run with `dart run example/shared_client_example.dart [city]`.
Future<void> main(List<String> args) async {
  final httpClient = http.Client();

  final forecast = OpenMeteoApi(httpClient: httpClient);
  final air = AirQualityApi(httpClient: httpClient);
  final elevation = ElevationApi(httpClient: httpClient);

  try {
    final place = await forecast.findLocation(
      args.isEmpty ? 'Ashgabat' : args.join(' '),
    );

    // Independent requests, so run them concurrently over the shared pool.
    final (weather, quality, metres) =
        await (
          forecast.getWeatherByCoordinate(
            latitude: place.latitude,
            longitude: place.longitude,
            current: [CurrentParam.temperature2m, CurrentParam.windSpeed10m],
          ),
          air.getAirQuality(
            latitude: place.latitude,
            longitude: place.longitude,
            current: [AirQualityParam.europeanAqi],
          ),
          elevation.getElevation(
            latitude: place.latitude,
            longitude: place.longitude,
          ),
        ).wait;

    print('${place.name}, ${place.country}');
    print(
      '  ${weather.current?.temperature2m}'
      '${weather.currentUnits?.temperature2m}, '
      'wind ${weather.current?.windSpeed10m}'
      '${weather.currentUnits?.windSpeed10m}',
    );
    print('  European AQI ${quality.current?.europeanAqi}');
    print('  $metres m above sea level');
  } on OpenMeteoException catch (error) {
    print('Failed: ${error.message}');
  } finally {
    // These are no-ops for a client we passed in — we close it ourselves.
    forecast.close();
    air.close();
    elevation.close();
    httpClient.close();
  }
}
