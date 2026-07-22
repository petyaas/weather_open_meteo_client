import 'dart:convert';

import 'package:test/test.dart';
import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

void main() {
  group('TimeConverter', () {
    const converter = TimeConverter();

    test('decodes ISO8601 as local wall time', () {
      final time = converter.fromJson('2026-07-22T14:30');

      expect(time, DateTime(2026, 7, 22, 14, 30));
      expect(time.isUtc, isFalse);
    });

    test('decodes unix epoch seconds as UTC', () {
      final time = converter.fromJson(1769092200);

      expect(time.isUtc, isTrue);
      expect(time, DateTime.utc(2026, 1, 22, 14, 30));
    });

    test('rejects anything else', () {
      expect(() => converter.fromJson(1.5), throwsFormatException);
    });
  });

  group('NullableTimeListConverter', () {
    test('preserves nulls inside the series', () {
      final decoded = const NullableTimeListConverter().fromJson([
        '2026-07-22T05:10',
        null,
      ]);

      expect(decoded, [DateTime(2026, 7, 22, 5, 10), null]);
    });

    test('maps a missing series to null', () {
      expect(const NullableTimeListConverter().fromJson(null), isNull);
    });
  });

  group('Location', () {
    test('parses a full result', () {
      final location = Location.fromJson(<String, dynamic>{
        'id': 4887398,
        'name': 'Chicago',
        'latitude': 41.85003,
        'longitude': -87.65005,
        'elevation': 179.0,
        'country': 'United States',
        'country_code': 'US',
        'admin1': 'Illinois',
        'timezone': 'America/Chicago',
        'population': 2721308,
        'feature_code': 'PPLA2',
      });

      expect(
        location,
        isA<Location>()
            .having((l) => l.id, 'id', 4887398)
            .having((l) => l.name, 'name', 'Chicago')
            .having((l) => l.latitude, 'latitude', 41.85003)
            .having((l) => l.longitude, 'longitude', -87.65005)
            .having((l) => l.countryCode, 'countryCode', 'US')
            .having((l) => l.population, 'population', 2721308),
      );
    });

    test('tolerates a result with only the required fields', () {
      final location = Location.fromJson(<String, dynamic>{
        'id': 1,
        'name': 'Nowhere',
        'latitude': 0.0,
        'longitude': 0.0,
      });

      expect(location.country, isNull);
      expect(location.population, isNull);
    });
  });

  group('HourlyWeather', () {
    test('parses series and leaves unrequested variables null', () {
      final hourly = HourlyWeather.fromJson(<String, dynamic>{
        'time': ['2026-07-22T00:00', '2026-07-22T01:00'],
        'temperature_2m': [19.2, 18.5],
        'weather_code': [2, 3],
      });

      expect(hourly.time, [DateTime(2026, 7, 22), DateTime(2026, 7, 22, 1)]);
      expect(hourly.temperature2m, [19.2, 18.5]);
      expect(hourly.weatherCode, [2, 3]);
      expect(hourly.relativeHumidity2m, isNull);
      expect(hourly.soilMoisture0To1cm, isNull);
    });

    test('accepts integers where a double is modelled', () {
      final hourly = HourlyWeather.fromJson(<String, dynamic>{
        'time': ['2026-07-22T00:00'],
        'temperature_2m': [19],
      });

      expect(hourly.temperature2m, [19.0]);
    });

    test('preserves gaps inside a series', () {
      final hourly = HourlyWeather.fromJson(<String, dynamic>{
        'time': ['2026-07-22T00:00', '2026-07-22T01:00'],
        'precipitation_probability': [0.0, null],
      });

      expect(hourly.precipitationProbability, [0.0, null]);
    });
  });

  group('DailyWeather', () {
    test('parses sunrise and sunset as timestamps', () {
      final daily = DailyWeather.fromJson(<String, dynamic>{
        'time': ['2026-07-22'],
        'sunrise': ['2026-07-22T05:10'],
        'sunset': ['2026-07-22T21:12'],
        'uv_index_max': [4.45],
      });

      expect(daily.time.single, DateTime(2026, 7, 22));
      expect(daily.sunrise?.single, DateTime(2026, 7, 22, 5, 10));
      expect(daily.sunset?.single, DateTime(2026, 7, 22, 21, 12));
      expect(daily.uvIndexMax, [4.45]);
    });
  });

  group('Weather', () {
    test('round trips through JSON', () {
      const body = '''
      {
        "latitude": 51.5,
        "longitude": -0.12,
        "timezone": "Europe/London",
        "daily_units": {"temperature_2m_max": "°C"},
        "daily": {
          "time": ["2026-07-22"],
          "temperature_2m_max": [25.9],
          "sunrise": ["2026-07-22T05:10"]
        }
      }
      ''';

      final weather = Weather.fromJson(
        jsonDecode(body) as Map<String, dynamic>,
      );
      final roundTripped = Weather.fromJson(weather.toJson());

      expect(roundTripped.daily?.temperature2mMax, [25.9]);
      expect(roundTripped.daily?.sunrise?.single, DateTime(2026, 7, 22, 5, 10));
      expect(roundTripped.dailyUnits?.temperature2mMax, '°C');
    });
  });

  group('parameter enums', () {
    test('carry the API variable names', () {
      expect(HourlyParam.relativeHumidity2m.value, 'relative_humidity_2m');
      expect(HourlyParam.soilMoisture0To1cm.value, 'soil_moisture_0_to_1cm');
      expect(DailyParam.windSpeed10mMax.value, 'wind_speed_10m_max');
      expect(CurrentParam.weatherCode.value, 'weather_code');
      expect(TemperatureUnit.celsius.value, 'celsius');
    });

    test('have no duplicate values', () {
      for (final values in [
        HourlyParam.values.map((e) => e.value),
        DailyParam.values.map((e) => e.value),
        CurrentParam.values.map((e) => e.value),
      ]) {
        expect(values.toSet(), hasLength(values.length));
      }
    });
  });
}
