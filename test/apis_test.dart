import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';
import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

class MockHttpClient extends Mock implements http.Client {}

class FakeUri extends Fake implements Uri {}

/// Envelope every endpoint returns, with one block filled in.
String envelope(String blocks) => '''
{
  "latitude": 52.5,
  "longitude": 13.4,
  "generationtime_ms": 0.4,
  "utc_offset_seconds": 3600,
  "timezone": "Europe/Berlin",
  "timezone_abbreviation": "CEST",
  "elevation": 38.0,
  $blocks
}
''';

void main() {
  setUpAll(() => registerFallbackValue(FakeUri()));

  late MockHttpClient httpClient;

  setUp(() => httpClient = MockHttpClient());

  void stub(String body, {int statusCode = 200}) {
    when(
      () => httpClient.get(any(), headers: any(named: 'headers')),
    ).thenAnswer((_) async => http.Response(body, statusCode));
  }

  Uri requestedUri() =>
      verify(
            () => httpClient.get(captureAny(), headers: any(named: 'headers')),
          ).captured.single
          as Uri;

  group('AirQualityApi', () {
    test(
      'requests the air quality endpoint with the chosen variables',
      () async {
        stub(
          envelope(
            '"current": {"time": "2026-07-22T14:00", "european_aqi": 26}',
          ),
        );

        final api = AirQualityApi(httpClient: httpClient);
        final result = await api.getAirQuality(
          latitude: 52.5,
          longitude: 13.4,
          current: [AirQualityParam.europeanAqi, AirQualityParam.pm25],
          hourly: [AirQualityParam.ozone],
          domains: AirQualityDomain.camsEurope,
        );

        final uri = requestedUri();
        expect(uri.host, 'air-quality-api.open-meteo.com');
        expect(uri.path, '/v1/air-quality');
        expect(uri.queryParameters['current'], 'european_aqi,pm2_5');
        expect(uri.queryParameters['hourly'], 'ozone');
        expect(uri.queryParameters['domains'], 'cams_europe');
        expect(result.current?.europeanAqi, 26);
        expect(result.elevation, 38.0);
      },
    );

    test('maps a rejection onto AirQualityRequestFailure', () async {
      stub('{"reason": "bad latitude"}', statusCode: 400);

      await expectLater(
        AirQualityApi(
          httpClient: httpClient,
        ).getAirQuality(latitude: 999, longitude: 0),
        throwsA(
          isA<AirQualityRequestFailure>().having(
            (e) => e.message,
            'message',
            'bad latitude',
          ),
        ),
      );
    });
  });

  group('MarineApi', () {
    test('sends hourly, daily and length unit', () async {
      stub(
        envelope(
          '"hourly": {"time": ["2026-07-22T00:00"], "wave_height": [2.34]}',
        ),
      );

      final result = await MarineApi(httpClient: httpClient).getMarine(
        latitude: 54.5,
        longitude: 8.0,
        hourly: [MarineHourlyParam.waveHeight],
        daily: [MarineDailyParam.waveHeightMax],
        lengthUnit: LengthUnit.imperial,
      );

      final query = requestedUri().queryParameters;
      expect(query['hourly'], 'wave_height');
      expect(query['daily'], 'wave_height_max');
      expect(query['length_unit'], 'imperial');
      expect(result.hourly?.waveHeight, [2.34]);
    });
  });

  group('FloodApi', () {
    test('requests river discharge and passes the ensemble flag', () async {
      stub(
        envelope(
          '"daily": {"time": ["2026-07-22"], "river_discharge": [5.27]}',
        ),
      );

      final result = await FloodApi(httpClient: httpClient).getRiverDischarge(
        latitude: 51.5,
        longitude: -0.12,
        daily: [FloodParam.riverDischarge],
        ensembleMembers: true,
      );

      final uri = requestedUri();
      expect(uri.host, 'flood-api.open-meteo.com');
      expect(uri.queryParameters['ensemble'], 'true');
      expect(result.daily?.riverDischarge, [5.27]);
    });
  });

  group('ClimateApi', () {
    test('requires dates and models, and sends them', () async {
      stub(
        envelope(
          '"daily": {"time": ["2050-01-01"], "temperature_2m_max": [8.8]}',
        ),
      );

      final result = await ClimateApi(httpClient: httpClient).getClimate(
        latitude: 52.5,
        longitude: 13.4,
        startDate: DateTime(2050, 1, 1),
        endDate: DateTime(2050, 1, 3),
        models: [ClimateModel.mriAgcm32S, ClimateModel.ecEarth3pHr],
        daily: [ClimateParam.temperature2mMax],
      );

      final query = requestedUri().queryParameters;
      expect(query['start_date'], '2050-01-01');
      expect(query['end_date'], '2050-01-03');
      expect(query['models'], 'MRI_AGCM3_2_S,EC_Earth3P_HR');
      expect(result.daily?.temperature2mMax, [8.8]);
    });
  });

  group('SatelliteRadiationApi', () {
    test('sends tilt and azimuth', () async {
      stub(
        envelope(
          '"hourly": {"time": ["2024-06-01T12:00"], "shortwave_radiation": [748.0]}',
        ),
      );

      await SatelliteRadiationApi(httpClient: httpClient).getSatelliteRadiation(
        latitude: 52.5,
        longitude: 13.4,
        hourly: [SatelliteHourlyParam.shortwaveRadiation],
        tilt: 30,
        azimuth: -90,
        models: [SatelliteModel.satelliteRadiationSeamless],
      );

      final query = requestedUri().queryParameters;
      expect(query['tilt'], '30.0');
      expect(query['azimuth'], '-90.0');
      expect(query['models'], 'satellite_radiation_seamless');
    });
  });

  group('HistoricalApi', () {
    test('hits the archive host and parses sunrise as a timestamp', () async {
      stub(
        envelope(
          '"daily": {"time": ["2020-07-01"], "temperature_2m_max": [22.7], '
          '"sunrise": ["2020-07-01T04:48"]}',
        ),
      );

      final result = await HistoricalApi(httpClient: httpClient).getHistorical(
        latitude: 52.5,
        longitude: 13.4,
        startDate: DateTime(2020, 7, 1),
        endDate: DateTime(2020, 7, 3),
        daily: [HistoricalDailyParam.temperature2mMax],
      );

      expect(requestedUri().host, 'archive-api.open-meteo.com');
      expect(result.daily?.sunrise?.single, DateTime(2020, 7, 1, 4, 48));
    });
  });

  group('EnsembleApi', () {
    const body = '''
    {
      "latitude": 52.5,
      "longitude": 13.4,
      "hourly_units": {"temperature_2m": "°C"},
      "hourly": {
        "time": ["2026-07-22T00:00", "2026-07-22T01:00"],
        "temperature_2m": [17.4, 17.0],
        "temperature_2m_member01": [18.0, 17.6],
        "temperature_2m_member02": [16.9, 16.5]
      }
    }
    ''';

    test('exposes the control run and each member', () async {
      stub(body);

      final result = await EnsembleApi(httpClient: httpClient).getEnsemble(
        latitude: 52.5,
        longitude: 13.4,
        models: [EnsembleModel.iconSeamlessEps],
        hourly: [EnsembleParam.temperature2m],
      );

      final hourly = result.hourly!;
      expect(hourly.time, hasLength(2));
      expect(hourly(EnsembleParam.temperature2m), [17.4, 17.0]);
      expect(hourly.member(EnsembleParam.temperature2m, 1), [18.0, 17.6]);
      expect(hourly.member(EnsembleParam.temperature2m, 2), [16.9, 16.5]);
      expect(hourly.memberCount(EnsembleParam.temperature2m), 2);
      expect(hourly.members(EnsembleParam.temperature2m), [
        [18.0, 17.6],
        [16.9, 16.5],
      ]);
      expect(result.hourlyUnits?['temperature_2m'], '°C');
    });

    test('returns null for a member that was not sent', () async {
      stub(body);

      final result = await EnsembleApi(httpClient: httpClient).getEnsemble(
        latitude: 52.5,
        longitude: 13.4,
        models: [EnsembleModel.iconSeamlessEps],
      );

      expect(result.hourly?.member(EnsembleParam.temperature2m, 9), isNull);
      expect(result.hourly?.memberCount(EnsembleParam.rain), 0);
    });

    test('sends models as a comma separated list', () async {
      stub(body);

      await EnsembleApi(httpClient: httpClient).getEnsemble(
        latitude: 52.5,
        longitude: 13.4,
        models: [EnsembleModel.iconSeamlessEps, EnsembleModel.gfsSeamless],
      );

      expect(
        requestedUri().queryParameters['models'],
        'icon_seamless_eps,gfs_seamless',
      );
    });
  });

  group('SeasonalApi', () {
    test('reads the daily ensemble block', () async {
      stub(
        envelope(
          '"daily_units": {"temperature_2m_max": "°C"}, '
          '"daily": {"time": ["2026-07-22"], "temperature_2m_max": [21.4], '
          '"temperature_2m_max_member01": [22.0]}',
        ),
      );

      final result = await SeasonalApi(httpClient: httpClient).getSeasonal(
        latitude: 52.5,
        longitude: 13.4,
        daily: [SeasonalParam.temperature2mMax],
      );

      final daily = result.daily!;
      expect(daily(SeasonalParam.temperature2mMax), [21.4]);
      expect(daily.memberCount(SeasonalParam.temperature2mMax), 1);
      expect(requestedUri().host, 'seasonal-api.open-meteo.com');
    });
  });

  group('ElevationApi', () {
    test('returns a single elevation', () async {
      stub('{"elevation": [38.0]}');

      final elevation = await ElevationApi(
        httpClient: httpClient,
      ).getElevation(latitude: 52.5, longitude: 13.4);

      expect(elevation, 38.0);
      expect(requestedUri().path, '/v1/elevation');
    });

    test('batches coordinates in order', () async {
      stub('{"elevation": [940.0, 7533.0]}');

      final elevations = await ElevationApi(
        httpClient: httpClient,
      ).getElevations(
        coordinates: [
          (latitude: 47.0, longitude: 8.0),
          (latitude: 27.98, longitude: 86.92),
        ],
      );

      final query = requestedUri().queryParameters;
      expect(query['latitude'], '47.0,27.98');
      expect(query['longitude'], '8.0,86.92');
      expect(elevations, [940.0, 7533.0]);
    });

    test('does not call the API for an empty list', () async {
      final elevations = await ElevationApi(
        httpClient: httpClient,
      ).getElevations(coordinates: []);

      expect(elevations, isEmpty);
      verifyNever(() => httpClient.get(any(), headers: any(named: 'headers')));
    });
  });

  group('shared client behaviour', () {
    test('every client leaves a caller-owned http client open', () {
      for (final client in <OpenMeteoClient>[
        AirQualityApi(httpClient: httpClient),
        MarineApi(httpClient: httpClient),
        FloodApi(httpClient: httpClient),
        ClimateApi(httpClient: httpClient),
        SatelliteRadiationApi(httpClient: httpClient),
        HistoricalApi(httpClient: httpClient),
        EnsembleApi(httpClient: httpClient),
        SeasonalApi(httpClient: httpClient),
        ElevationApi(httpClient: httpClient),
        OpenMeteoApi(httpClient: httpClient),
      ]) {
        client.close();
      }

      verifyNever(() => httpClient.close());
    });

    test('every param enum carries a non-empty API value', () {
      final all = <ApiParam>[
        ...AirQualityParam.values,
        ...MarineHourlyParam.values,
        ...MarineDailyParam.values,
        ...FloodParam.values,
        ...ClimateParam.values,
        ...SatelliteHourlyParam.values,
        ...SatelliteDailyParam.values,
        ...EnsembleParam.values,
        ...SeasonalParam.values,
        ...HistoricalHourlyParam.values,
        ...HistoricalDailyParam.values,
      ];

      expect(all, hasLength(greaterThan(200)));
      for (final param in all) {
        expect(param.value, isNotEmpty);
        expect(param.value, isNot(contains(' ')));
      }
    });
  });

  group('baseUri', () {
    test('every API sends its endpoint path to the custom server', () async {
      final base = Uri.parse('http://localhost:8080/om');
      final calls = <String, Future<Object?> Function()>{
        '/om/v1/archive (historical)':
            () => HistoricalApi(
              httpClient: httpClient,
              baseUri: base,
            ).getHistorical(
              latitude: 1,
              longitude: 2,
              startDate: DateTime(2020),
              endDate: DateTime(2020),
            ),
        '/om/v1/air-quality':
            () => AirQualityApi(
              httpClient: httpClient,
              baseUri: base,
            ).getAirQuality(latitude: 1, longitude: 2),
        '/om/v1/marine':
            () => MarineApi(
              httpClient: httpClient,
              baseUri: base,
            ).getMarine(latitude: 1, longitude: 2),
        '/om/v1/flood':
            () => FloodApi(
              httpClient: httpClient,
              baseUri: base,
            ).getRiverDischarge(latitude: 1, longitude: 2),
        '/om/v1/archive (satellite)':
            () => SatelliteRadiationApi(
              httpClient: httpClient,
              baseUri: base,
            ).getSatelliteRadiation(latitude: 1, longitude: 2),
        '/om/v1/ensemble':
            () =>
                EnsembleApi(httpClient: httpClient, baseUri: base).getEnsemble(
                  latitude: 1,
                  longitude: 2,
                  models: [EnsembleModel.iconSeamlessEps],
                ),
        '/om/v1/climate':
            () => ClimateApi(httpClient: httpClient, baseUri: base).getClimate(
              latitude: 1,
              longitude: 2,
              startDate: DateTime(2030),
              endDate: DateTime(2030),
              models: [ClimateModel.mriAgcm32S],
            ),
        '/om/v1/seasonal':
            () => SeasonalApi(
              httpClient: httpClient,
              baseUri: base,
            ).getSeasonal(latitude: 1, longitude: 2),
      };

      for (final MapEntry(key: label, value: call) in calls.entries) {
        httpClient = MockHttpClient();
        stub(envelope('"hourly_units": {}'));
        await call();

        final uri = requestedUri();
        expect(uri.scheme, 'http', reason: label);
        expect(uri.host, 'localhost', reason: label);
        expect(uri.port, 8080, reason: label);
        expect(uri.path, label.split(' ').first, reason: label);
      }
    });

    test('every API sends its userAgent', () async {
      const agent = 'my-app/2.0';
      final calls = <String, Future<Object?> Function()>{
        'historical':
            () => HistoricalApi(
              httpClient: httpClient,
              userAgent: agent,
            ).getHistorical(
              latitude: 1,
              longitude: 2,
              startDate: DateTime(2020),
              endDate: DateTime(2020),
            ),
        'air quality':
            () => AirQualityApi(
              httpClient: httpClient,
              userAgent: agent,
            ).getAirQuality(latitude: 1, longitude: 2),
        'marine':
            () => MarineApi(
              httpClient: httpClient,
              userAgent: agent,
            ).getMarine(latitude: 1, longitude: 2),
        'flood':
            () => FloodApi(
              httpClient: httpClient,
              userAgent: agent,
            ).getRiverDischarge(latitude: 1, longitude: 2),
        'satellite':
            () => SatelliteRadiationApi(
              httpClient: httpClient,
              userAgent: agent,
            ).getSatelliteRadiation(latitude: 1, longitude: 2),
        'ensemble':
            () => EnsembleApi(
              httpClient: httpClient,
              userAgent: agent,
            ).getEnsemble(
              latitude: 1,
              longitude: 2,
              models: [EnsembleModel.iconSeamlessEps],
            ),
        'climate':
            () =>
                ClimateApi(httpClient: httpClient, userAgent: agent).getClimate(
                  latitude: 1,
                  longitude: 2,
                  startDate: DateTime(2030),
                  endDate: DateTime(2030),
                  models: [ClimateModel.mriAgcm32S],
                ),
        'seasonal':
            () => SeasonalApi(
              httpClient: httpClient,
              userAgent: agent,
            ).getSeasonal(latitude: 1, longitude: 2),
        'elevation':
            () => ElevationApi(
              httpClient: httpClient,
              userAgent: agent,
            ).getElevation(latitude: 1, longitude: 2),
      };

      for (final MapEntry(key: label, value: call) in calls.entries) {
        httpClient = MockHttpClient();
        stub(
          label == 'elevation'
              ? '{"elevation": [38.0]}'
              : envelope('"hourly_units": {}'),
        );
        await call();

        final headers =
            verify(
              () =>
                  httpClient.get(any(), headers: captureAny(named: 'headers')),
            ).captured.single;
        expect(headers, {'User-Agent': agent}, reason: label);
      }
    });

    test('ElevationApi uses the custom server too', () async {
      stub('{"elevation": [38.0]}');
      await ElevationApi(
        httpClient: httpClient,
        baseUri: Uri.parse('http://localhost:8080'),
      ).getElevation(latitude: 1, longitude: 2);

      expect(
        requestedUri().toString(),
        startsWith('http://localhost:8080/v1/elevation?'),
      );
    });
  });

  group('model identifiers', () {
    // Verified against the live API on 2026-12-16; the 1.1 values of the
    // non-seamless ensemble and satellite models were rejected with a 400.
    test('ensemble models use the current API names', () {
      expect(EnsembleModel.gfs025.value, 'ncep_gefs025');
      expect(EnsembleModel.ecmwfIfs025.value, 'ecmwf_ifs025_ensemble');
      expect(
        EnsembleModel.googleWeathernext2.value,
        'google_weathernext2_ensemble',
      );
      expect(EnsembleModel.ecmwfIfs01.value, 'ecmwf_ifs01_ensemble');
    });

    test('satellite models use the current API names', () {
      expect(
        SatelliteModel.satelliteRadiationEumetsatSarah3.value,
        'eumetsat_sarah3',
      );
      expect(SatelliteModel.satelliteRadiationJmaMtg.value, 'jma_jaxa_mtg_fci');
      expect(SatelliteModel.noaaGoes19.value, 'noaa_goes19');
    });

    test('model identifiers are unique', () {
      for (final List<ApiParam> values in [
        EnsembleModel.values,
        SatelliteModel.values,
      ]) {
        final names = values.map((e) => e.value).toList();
        expect(names.toSet(), hasLength(names.length));
      }
    });
  });
}
