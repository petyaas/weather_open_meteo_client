# Examples

Every file here is runnable on its own, with no API key and no setup:

```bash
dart run example/example.dart London
```

| File | Shows |
| --- | --- |
| [`example.dart`](example.dart) | Current conditions and a 3-day forecast for a city |
| [`air_quality_example.dart`](air_quality_example.dart) | Pollutants, AQI bands and pollen |
| [`marine_example.dart`](marine_example.dart) | Waves, swell and sea surface temperature |
| [`historical_example.dart`](historical_example.dart) | Summarising a year of reanalysis data |
| [`ensemble_example.dart`](ensemble_example.dart) | Forecast uncertainty across ensemble members |
| [`geocoding_elevation_example.dart`](geocoding_elevation_example.dart) | Disambiguating place names, batching elevation lookups |
| [`error_handling_example.dart`](error_handling_example.dart) | Every failure mode and how to tell them apart |
| [`shared_client_example.dart`](shared_client_example.dart) | Reusing one HTTP client across endpoints, concurrently |

## The shortest useful program

```dart
import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

Future<void> main() async {
  final api = OpenMeteoApi();
  final weather = await api.getWeatherByCityName('London');

  print('${weather.current?.temperature2m}'
      '${weather.currentUnits?.temperature2m}');

  api.close();
}
```

## Picking variables

Every endpoint takes its variables as enum values and returns them as fields of
the same name. Anything you did not ask for stays `null`.

```dart
final weather = await api.getWeatherByCoordinate(
  latitude: 51.5072,
  longitude: -0.1275,
  current: [CurrentParam.temperature2m, CurrentParam.weatherCode],
  hourly: [HourlyParam.precipitationProbability],
  daily: [DailyParam.sunrise, DailyParam.sunset],
  forecastDays: 3,
);

weather.current?.temperature2m;   // 25.9
weather.hourly?.temperature2m;    // null — not requested
weather.daily?.sunrise?.first;    // a DateTime
```

## Reading a series

Series are aligned with the `time` list of the block they belong to, so index
into both together. Individual entries can be null where a value is missing.

```dart
final hourly = weather.hourly!;
for (var i = 0; i < hourly.time.length; i++) {
  print('${hourly.time[i]}: ${hourly.temperature2m?[i]}');
}
```

## Things worth knowing

- **Timestamps are always `DateTime`**, whether you request ISO8601 or
  `TimeFormat.unixtime`. Unix timestamps decode as UTC; ISO8601 ones decode as
  local wall time in the requested `timezone`.
- **Missing data is not an error.** Marine variables inland, or pollen outside
  Europe, come back as `null` from a successful request — see
  [`error_handling_example.dart`](error_handling_example.dart).
- **One client, reused.** Each API object opens its own HTTP client unless you
  pass one; create it once and `close()` when done.
- **Ensembles are keyed by variable**, not typed fields, because the member
  count depends on the models requested — see
  [`ensemble_example.dart`](ensemble_example.dart).
