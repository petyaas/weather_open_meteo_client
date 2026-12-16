import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';
import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

class MockHttpClient extends Mock implements http.Client {}

class FakeUri extends Fake implements Uri {}

/// Minimal forecast body: enough for [Weather.fromJson] to succeed.
const _forecastBody = '''
{
  "latitude": 51.5,
  "longitude": -0.12,
  "generationtime_ms": 0.42,
  "utc_offset_seconds": 3600,
  "timezone": "Europe/London",
  "timezone_abbreviation": "GMT+1",
  "elevation": 10.0,
  "current_units": {"time": "iso8601", "temperature_2m": "°C"},
  "current": {"time": "2026-07-22T14:30", "interval": 900, "temperature_2m": 25.9}
}
''';

const _geocodingBody = '''
{
  "results": [
    {
      "id": 2643743,
      "name": "London",
      "latitude": 51.50853,
      "longitude": -0.12574,
      "country": "United Kingdom",
      "country_code": "GB",
      "admin1": "England",
      "population": 8961989,
      "feature_code": "PPLC"
    }
  ]
}
''';

void main() {
  setUpAll(() => registerFallbackValue(FakeUri()));

  late MockHttpClient httpClient;
  late OpenMeteoApi api;

  /// Makes every request return [body] with [statusCode].
  void stub(String body, {int statusCode = 200}) {
    when(
      () => httpClient.get(any()),
    ).thenAnswer((_) async => http.Response(body, statusCode));
  }

  /// The URI of the [n]th request the client made.
  Uri requestedUri({int n = 0}) =>
      verify(() => httpClient.get(captureAny())).captured[n] as Uri;

  setUp(() {
    httpClient = MockHttpClient();
    api = OpenMeteoApi(httpClient: httpClient);
  });

  group('constructor', () {
    test('does not require an httpClient', () {
      expect(OpenMeteoApi(), isNotNull);
    });

    test('close leaves a caller-owned client open', () {
      api.close();
      verifyNever(() => httpClient.close());
    });
  });

  group('getWeatherByCoordinate', () {
    test('requests the forecast endpoint with the coordinate', () async {
      stub(_forecastBody);

      await api.getWeatherByCoordinate(latitude: 51.5, longitude: -0.12);

      final uri = requestedUri();
      expect(uri.host, 'api.open-meteo.com');
      expect(uri.path, '/v1/forecast');
      expect(uri.queryParameters['latitude'], '51.5');
      expect(uri.queryParameters['longitude'], '-0.12');
    });

    test('sends requested variables as comma separated API names', () async {
      stub(_forecastBody);

      await api.getWeatherByCoordinate(
        latitude: 51.5,
        longitude: -0.12,
        current: [CurrentParam.temperature2m, CurrentParam.isDay],
        hourly: [HourlyParam.relativeHumidity2m, HourlyParam.weatherCode],
        daily: [DailyParam.sunrise, DailyParam.uvIndexMax],
      );

      final query = requestedUri().queryParameters;
      expect(query['current'], 'temperature_2m,is_day');
      expect(query['hourly'], 'relative_humidity_2m,weather_code');
      expect(query['daily'], 'sunrise,uv_index_max');
    });

    test('omits variable parameters that were not requested', () async {
      stub(_forecastBody);

      await api.getWeatherByCoordinate(latitude: 51.5, longitude: -0.12);

      final query = requestedUri().queryParameters;
      expect(query, isNot(contains('current')));
      expect(query, isNot(contains('hourly')));
      expect(query, isNot(contains('daily')));
    });

    test('sends units and formats using their API values', () async {
      stub(_forecastBody);

      await api.getWeatherByCoordinate(
        latitude: 51.5,
        longitude: -0.12,
        temperatureUnit: TemperatureUnit.fahrenheit,
        windSpeedUnit: WindSpeedUnit.mph,
        precipitationUnit: PrecipitationUnit.inch,
        timeFormat: TimeFormat.unixtime,
        cellSelection: CellSelection.nearest,
        timezone: Timezone.europeLondon,
      );

      final query = requestedUri().queryParameters;
      expect(query['temperature_unit'], 'fahrenheit');
      expect(query['wind_speed_unit'], 'mph');
      expect(query['precipitation_unit'], 'inch');
      expect(query['timeformat'], 'unixtime');
      expect(query['cell_selection'], 'nearest');
      expect(query['timezone'], 'Europe/London');
    });

    test('defaults timezone to auto', () async {
      stub(_forecastBody);

      await api.getWeatherByCoordinate(latitude: 51.5, longitude: -0.12);

      expect(requestedUri().queryParameters['timezone'], 'auto');
    });

    test('formats date ranges as ISO8601 calendar dates', () async {
      stub(_forecastBody);

      await api.getWeatherByCoordinate(
        latitude: 51.5,
        longitude: -0.12,
        startDate: DateTime(2026, 1, 5),
        endDate: DateTime(2026, 11, 20),
      );

      final query = requestedUri().queryParameters;
      expect(query['start_date'], '2026-01-05');
      expect(query['end_date'], '2026-11-20');
    });

    test('parses the response into a Weather', () async {
      stub(_forecastBody);

      final weather = await api.getWeatherByCoordinate(
        latitude: 51.5,
        longitude: -0.12,
      );

      expect(weather.latitude, 51.5);
      expect(weather.timezone, 'Europe/London');
      expect(weather.utcOffsetSeconds, 3600);
      expect(weather.current?.temperature2m, 25.9);
      expect(weather.current?.interval, 900);
      expect(weather.current?.time, DateTime(2026, 7, 22, 14, 30));
      expect(weather.currentUnits?.temperature2m, '°C');
      expect(weather.hourly, isNull);
      expect(weather.daily, isNull);
    });

    test('throws WeatherRequestFailure carrying the API reason', () async {
      stub(
        '{"error": true, "reason": "Latitude must be in range"}',
        statusCode: 400,
      );

      await expectLater(
        api.getWeatherByCoordinate(latitude: 999, longitude: 0),
        throwsA(
          isA<WeatherRequestFailure>()
              .having((e) => e.message, 'message', 'Latitude must be in range')
              .having((e) => e.uri?.host, 'uri.host', 'api.open-meteo.com'),
        ),
      );
    });

    test('falls back to the raw body when it is not the error shape', () async {
      stub('upstream exploded', statusCode: 500);

      await expectLater(
        api.getWeatherByCoordinate(latitude: 51.5, longitude: -0.12),
        throwsA(
          isA<WeatherRequestFailure>().having(
            (e) => e.message,
            'message',
            'upstream exploded',
          ),
        ),
      );
    });

    test('wraps transport failures', () async {
      when(
        () => httpClient.get(any()),
      ).thenThrow(http.ClientException('no route to host'));

      await expectLater(
        api.getWeatherByCoordinate(latitude: 51.5, longitude: -0.12),
        throwsA(
          isA<WeatherRequestFailure>().having(
            (e) => e.message,
            'message',
            contains('no route to host'),
          ),
        ),
      );
    });

    test('throws WeatherResponseFailure on an unexpected shape', () async {
      stub('{"longitude": -0.12}');

      await expectLater(
        api.getWeatherByCoordinate(latitude: 51.5, longitude: -0.12),
        throwsA(isA<WeatherResponseFailure>()),
      );
    });

    test('throws WeatherRequestFailure on a malformed body', () async {
      stub('not json at all');

      await expectLater(
        api.getWeatherByCoordinate(latitude: 51.5, longitude: -0.12),
        throwsA(isA<WeatherRequestFailure>()),
      );
    });
  });

  group('searchLocations', () {
    test('requests the geocoding endpoint', () async {
      stub(_geocodingBody);

      await api.searchLocations('London', count: 3, language: 'en');

      final uri = requestedUri();
      expect(uri.host, 'geocoding-api.open-meteo.com');
      expect(uri.path, '/v1/search');
      expect(uri.queryParameters['name'], 'London');
      expect(uri.queryParameters['count'], '3');
      expect(uri.queryParameters['language'], 'en');
    });

    test('parses results', () async {
      stub(_geocodingBody);

      final results = await api.searchLocations('London');

      expect(results, hasLength(1));
      expect(
        results.single,
        isA<Location>()
            .having((l) => l.id, 'id', 2643743)
            .having((l) => l.name, 'name', 'London')
            .having((l) => l.latitude, 'latitude', 51.50853)
            .having((l) => l.country, 'country', 'United Kingdom')
            .having((l) => l.countryCode, 'countryCode', 'GB')
            .having((l) => l.admin1, 'admin1', 'England')
            .having((l) => l.featureCode, 'featureCode', 'PPLC'),
      );
    });

    test('returns an empty list when the API omits results', () async {
      stub('{"generationtime_ms": 0.5}');

      expect(await api.searchLocations('nowhere'), isEmpty);
    });

    test('throws LocationRequestFailure on a non-200', () async {
      stub('{"reason": "bad request"}', statusCode: 400);

      await expectLater(
        api.searchLocations('London'),
        throwsA(
          isA<LocationRequestFailure>().having(
            (e) => e.message,
            'message',
            'bad request',
          ),
        ),
      );
    });
  });

  group('findLocation', () {
    test('asks for a single result', () async {
      stub(_geocodingBody);

      await api.findLocation('London');

      expect(requestedUri().queryParameters['count'], '1');
    });

    test('throws LocationNotFoundFailure when nothing matches', () async {
      stub('{}');

      await expectLater(
        api.findLocation('nowhere'),
        throwsA(
          isA<LocationNotFoundFailure>().having(
            (e) => e.query,
            'query',
            'nowhere',
          ),
        ),
      );
    });
  });

  group('custom server', () {
    test('defaults to the public hosts over https', () async {
      stub(_forecastBody);
      await api.getWeatherByCoordinate(latitude: 1, longitude: 2);

      final uri = requestedUri();
      expect(uri.scheme, 'https');
      expect(uri.host, 'api.open-meteo.com');
      expect(api.baseUri, isNull);
      expect(api.geocodingBaseUri, isNull);
    });

    test('sends forecasts to baseUri with its scheme and port', () async {
      stub(_forecastBody);
      api = OpenMeteoApi(
        httpClient: httpClient,
        baseUri: Uri.parse('http://localhost:8080'),
      );
      await api.getWeatherByCoordinate(latitude: 1, longitude: 2);

      final uri = requestedUri();
      expect(uri.scheme, 'http');
      expect(uri.host, 'localhost');
      expect(uri.port, 8080);
      expect(uri.path, '/v1/forecast');
      expect(uri.queryParameters['latitude'], '1.0');
    });

    test('appends the endpoint path to a path prefix', () async {
      stub(_forecastBody);
      api = OpenMeteoApi(
        httpClient: httpClient,
        baseUri: Uri.parse('https://example.com/meteo/'),
      );
      await api.getWeatherByCoordinate(latitude: 1, longitude: 2);

      expect(
        requestedUri().toString(),
        startsWith('https://example.com/meteo/v1/forecast?'),
      );
    });

    test('keeps query parameters of baseUri, such as an apikey', () async {
      stub(_forecastBody);
      api = OpenMeteoApi(
        httpClient: httpClient,
        baseUri: Uri.parse('https://customer-api.open-meteo.com?apikey=k'),
      );
      await api.getWeatherByCoordinate(latitude: 1, longitude: 2);

      final uri = requestedUri();
      expect(uri.queryParameters['apikey'], 'k');
      expect(uri.queryParameters['latitude'], '1.0');
    });

    test(
      'keeps geocoding on the public host when only baseUri is set',
      () async {
        stub(_geocodingBody);
        api = OpenMeteoApi(
          httpClient: httpClient,
          baseUri: Uri.parse('http://localhost:8080'),
        );
        await api.searchLocations('London');

        final uri = requestedUri();
        expect(uri.scheme, 'https');
        expect(uri.host, 'geocoding-api.open-meteo.com');
      },
    );

    test('sends geocoding to geocodingBaseUri', () async {
      stub(_geocodingBody);
      api = OpenMeteoApi(
        httpClient: httpClient,
        geocodingBaseUri: Uri.parse('http://geo.local:9000'),
      );
      await api.searchLocations('London');

      final uri = requestedUri();
      expect(uri.toString(), startsWith('http://geo.local:9000/v1/search?'));
      expect(uri.queryParameters['name'], 'London');
    });

    test('rejects a base URI that is not absolute http or https', () {
      expect(
        () => OpenMeteoApi(baseUri: Uri.parse('localhost:8080')),
        throwsArgumentError,
      );
      expect(
        () => OpenMeteoApi(baseUri: Uri.parse('/v1')),
        throwsArgumentError,
      );
      expect(
        () => OpenMeteoApi(geocodingBaseUri: Uri.parse('ftp://example.com')),
        throwsArgumentError,
      );
    });
  });

  group('getWeatherByCityName', () {
    test('geocodes then forecasts for the resolved coordinate', () async {
      when(() => httpClient.get(any())).thenAnswer((invocation) async {
        final uri = invocation.positionalArguments.first as Uri;
        return uri.host == 'geocoding-api.open-meteo.com'
            ? http.Response(_geocodingBody, 200)
            : http.Response(_forecastBody, 200);
      });

      final weather = await api.getWeatherByCityName('London');

      final forecastUri = requestedUri(n: 1);
      expect(forecastUri.host, 'api.open-meteo.com');
      expect(forecastUri.queryParameters['latitude'], '51.50853');
      expect(forecastUri.queryParameters['longitude'], '-0.12574');
      expect(weather.current?.temperature2m, 25.9);
    });

    test('requests default current conditions when none are given', () async {
      when(() => httpClient.get(any())).thenAnswer((invocation) async {
        final uri = invocation.positionalArguments.first as Uri;
        return uri.host == 'geocoding-api.open-meteo.com'
            ? http.Response(_geocodingBody, 200)
            : http.Response(_forecastBody, 200);
      });

      await api.getWeatherByCityName('London');

      final current = requestedUri(n: 1).queryParameters['current'];
      expect(current, contains('temperature_2m'));
      expect(current, contains('weather_code'));
    });

    test('honours explicitly requested variables', () async {
      when(() => httpClient.get(any())).thenAnswer((invocation) async {
        final uri = invocation.positionalArguments.first as Uri;
        return uri.host == 'geocoding-api.open-meteo.com'
            ? http.Response(_geocodingBody, 200)
            : http.Response(_forecastBody, 200);
      });

      await api.getWeatherByCityName(
        'London',
        daily: [DailyParam.temperature2mMax],
      );

      final query = requestedUri(n: 1).queryParameters;
      expect(query['daily'], 'temperature_2m_max');
      expect(query, isNot(contains('current')));
    });

    test('propagates LocationNotFoundFailure without forecasting', () async {
      stub('{"results": []}');

      await expectLater(
        api.getWeatherByCityName('nowhere'),
        throwsA(isA<LocationNotFoundFailure>()),
      );
      verify(() => httpClient.get(any())).called(1);
    });
  });

  group('exceptions', () {
    test('are all OpenMeteoException', () {
      expect(const WeatherRequestFailure('boom'), isA<OpenMeteoException>());
      expect(const LocationNotFoundFailure('x'), isA<OpenMeteoException>());
    });

    test('toString names the failure and its reason', () {
      expect(
        const WeatherRequestFailure('bad latitude').toString(),
        'WeatherRequestFailure: bad latitude',
      );
    });
  });

  group('round trip', () {
    test('Weather survives toJson/fromJson', () {
      final weather = Weather.fromJson(
        jsonDecode(_forecastBody) as Map<String, dynamic>,
      );

      final roundTripped = Weather.fromJson(weather.toJson());

      expect(roundTripped.latitude, weather.latitude);
      expect(roundTripped.current?.time, weather.current?.time);
      expect(roundTripped.current?.temperature2m, 25.9);
    });
  });
}
