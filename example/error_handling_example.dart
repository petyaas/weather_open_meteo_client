import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

/// Every way a request can fail, and how to tell them apart.
///
/// All failures derive from [OpenMeteoException], so a single catch clause is
/// enough when the distinction does not matter. [OpenMeteoException.message]
/// carries the API's own `reason` where it sends one, and
/// [OpenMeteoException.uri] the request that failed.
///
/// Run with `dart run example/error_handling_example.dart`.
Future<void> main() async {
  final api = OpenMeteoApi();

  // A place that does not exist. Note this is thrown before any forecast
  // request is made.
  try {
    await api.getWeatherByCityName('zzzz not a real place');
  } on LocationNotFoundFailure catch (error) {
    print('Not found : ${error.message}');
    print('            query was "${error.query}"');
  }

  // A coordinate the API rejects. The message is Open-Meteo's own wording.
  try {
    await api.getWeatherByCoordinate(
      latitude: 91,
      longitude: 0,
      current: [CurrentParam.temperature2m],
    );
  } on WeatherRequestFailure catch (error) {
    print('Rejected  : ${error.message}');
    print('            ${error.uri?.host}${error.uri?.path}');
  }

  // Requesting a date range the archive does not cover.
  final archive = HistoricalApi();
  try {
    await archive.getHistorical(
      latitude: 52.52,
      longitude: 13.41,
      startDate: DateTime(1800),
      endDate: DateTime(1800, 12, 31),
      daily: [HistoricalDailyParam.temperature2mMax],
    );
  } on HistoricalRequestFailure catch (error) {
    print('Too early : ${error.message}');
  }
  archive.close();

  // Catching the base type handles every endpoint at once.
  final marine = MarineApi();
  try {
    await marine.getMarine(latitude: 999, longitude: 999);
  } on OpenMeteoException catch (error) {
    print('Any failure: ${error.runtimeType} — ${error.message}');
  }
  marine.close();

  // Requesting marine data inland is not an error: the request succeeds and
  // the series come back null. Guard on the value, not on an exception.
  final inland = MarineApi();
  final dry = await inland.getMarine(
    latitude: 48.2,
    longitude: 16.4,
    current: [MarineHourlyParam.waveHeight],
  );
  print(
    'Inland    : waveHeight is ${dry.current?.waveHeight} '
    '(no exception — check for null)',
  );
  inland.close();

  api.close();
}
