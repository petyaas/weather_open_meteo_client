# weather_open_meteo_client

A Dart client for **every** free [Open-Meteo](https://open-meteo.com/) API.
**No API key required.**

Pure Dart — works in Flutter apps, server-side Dart and CLI tools alike.

| API | Client | Returns |
| --- | --- | --- |
| [Forecast](https://open-meteo.com/en/docs) | `OpenMeteoApi` | Current, hourly and daily weather |
| [Geocoding](https://open-meteo.com/en/docs/geocoding-api) | `OpenMeteoApi` | Places matching a name |
| [Historical](https://open-meteo.com/en/docs/historical-weather-api) | `HistoricalApi` | Reanalysis back to 1940 |
| [Air Quality](https://open-meteo.com/en/docs/air-quality-api) | `AirQualityApi` | Pollutants, pollen, AQI |
| [Marine](https://open-meteo.com/en/docs/marine-weather-api) | `MarineApi` | Waves, swell, currents |
| [Flood](https://open-meteo.com/en/docs/flood-api) | `FloodApi` | River discharge |
| [Climate](https://open-meteo.com/en/docs/climate-api) | `ClimateApi` | CMIP6 projections |
| [Ensemble](https://open-meteo.com/en/docs/ensemble-api) | `EnsembleApi` | Per-member forecasts |
| [Seasonal](https://open-meteo.com/en/docs/seasonal-forecast-api) | `SeasonalApi` | Months ahead, as an ensemble |
| [Satellite Radiation](https://open-meteo.com/en/docs/satellite-radiation-api) | `SatelliteRadiationApi` | Solar irradiance |
| [Elevation](https://open-meteo.com/en/docs/elevation-api) | `ElevationApi` | Terrain height |

Every client takes the same shape: pass the variables you want as enum values,
read them back as typed fields of the same name.

## Install

```yaml
dependencies:
  weather_open_meteo_client: ^1.3.0
```

## Usage

### By city name

```dart
import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

final api = OpenMeteoApi();
final weather = await api.getWeatherByCityName('London');

print('${weather.current?.temperature2m}${weather.currentUnits?.temperature2m}');
api.close();
```

### By coordinate

Request exactly the variables you need — each one is an enum value, and the
matching field on the response carries the same name:

```dart
final weather = await api.getWeatherByCoordinate(
  latitude: 51.5072,
  longitude: -0.1275,
  current: [CurrentParam.temperature2m, CurrentParam.weatherCode],
  hourly: [HourlyParam.temperature2m, HourlyParam.precipitationProbability],
  daily: [DailyParam.temperature2mMax, DailyParam.sunrise, DailyParam.sunset],
  forecastDays: 3,
);

print(weather.current?.temperature2m);          // 25.9
print(weather.hourly?.temperature2m?.first);    // 19.2
print(weather.daily?.sunrise?.first);           // DateTime
```

Anything you did not request stays `null`, and every series is aligned with the
`time` series of the block it belongs to:

```dart
final hourly = weather.hourly!;
for (var i = 0; i < hourly.time.length; i++) {
  print('${hourly.time[i]}: ${hourly.temperature2m?[i]}');
}
```

### 15-minute data

`minutely15:` returns series at 15-minute steps — nowcasting rain, solar output
and the like. `forecastMinutely15` and `pastMinutely15` count steps, so `4` is
one hour:

```dart
final weather = await api.getWeatherByCoordinate(
  latitude: 52.52,
  longitude: 13.41,
  minutely15: [Minutely15Param.precipitation, Minutely15Param.weatherCode],
  forecastMinutely15: 8,  // the next two hours
);

final m15 = weather.minutely15!;
print('${m15.time.first}: ${m15.precipitation?.first} mm');
```

Models in central Europe and North America compute these natively; elsewhere
the API interpolates hourly data.

### Units and options

```dart
await api.getWeatherByCoordinate(
  latitude: 51.5072,
  longitude: -0.1275,
  current: [CurrentParam.temperature2m],
  temperatureUnit: TemperatureUnit.fahrenheit,
  windSpeedUnit: WindSpeedUnit.mph,
  precipitationUnit: PrecipitationUnit.inch,
  timezone: Timezone.europeLondon,   // any IANA name; defaults to Timezone.auto
  pastDays: 2,
  startDate: DateTime(2026, 1, 1),   // or an explicit interval
  endDate: DateTime(2026, 1, 7),
);
```

Timestamps always arrive as `DateTime`, whether the API was asked for ISO8601 or
`TimeFormat.unixtime`. Unix timestamps decode as UTC; ISO8601 ones decode as
local wall time in the requested `timezone`.

### Geocoding

```dart
final places = await api.searchLocations('Springfield', count: 5);
for (final place in places) {
  print('${place.name}, ${place.admin1}, ${place.country} — ${place.population}');
}

final best = await api.findLocation('London');  // throws if nothing matches
```

### Errors

Every failure is an `OpenMeteoException`, carrying the reason reported by the
API and the request that failed:

```dart
try {
  await api.getWeatherByCityName('nowhere at all');
} on LocationNotFoundFailure catch (e) {
  print(e.message);
} on OpenMeteoException catch (e) {
  print('${e.message} (${e.uri})');
}
```

| Exception | Thrown when |
| --- | --- |
| `WeatherRequestFailure` | A forecast request failed or was rejected |
| `WeatherResponseFailure` | A forecast response could not be parsed |
| `LocationRequestFailure` | A geocoding request failed or was rejected |
| `LocationNotFoundFailure` | No place matched the query |

### Lifetime

`OpenMeteoApi` creates an `http.Client` unless you pass one. Reuse a single
instance and `close()` it when done; a client you passed in is left for you to
close.

```dart
final api = OpenMeteoApi(httpClient: myClient);  // shared, not closed by close()
```

### User agent

Name your app with `userAgent`, which every client sends as the `User-Agent`
header. Open-Meteo uses it to tell apps apart, so your usage is not counted
together with every other app on this package. Browsers do not let a page set
this header, so it has no effect on the web.

```dart
final api = OpenMeteoApi(userAgent: 'my_weather_app/2.1');
```

### Self-hosted or commercial server

Every client takes a `baseUri` that replaces the public host — useful for a
[self-hosted](https://github.com/open-meteo/open-meteo) instance. Scheme, port
and a path prefix are honoured; the endpoint path is appended.

```dart
final api = OpenMeteoApi(baseUri: Uri.parse('http://localhost:8080'));
final marine = MarineApi(baseUri: Uri.parse('https://meteo.example.com/om'));
```

Query parameters on `baseUri` are sent with every request, so the commercial
API works by putting the key there:

```dart
final api = OpenMeteoApi(
  baseUri: Uri.parse('https://customer-api.open-meteo.com?apikey=YOUR_KEY'),
);
```

Geocoding is a separate service that a self-hosted server does not include, so
`OpenMeteoApi` keeps using the public geocoding API unless you also pass
`geocodingBaseUri`.

## The other APIs

Each endpoint has its own client and its own variable enums, but they all work
the way the forecast API does.

```dart
final air = await AirQualityApi().getAirQuality(
  latitude: 52.52,
  longitude: 13.41,
  current: [AirQualityParam.europeanAqi, AirQualityParam.pm25],
);
print('${air.current?.europeanAqi} ${air.currentUnits?.pm25}');

final sea = await MarineApi().getMarine(
  latitude: 54.54,
  longitude: 8.0,
  hourly: [MarineHourlyParam.waveHeight, MarineHourlyParam.swellWavePeriod],
);

final past = await HistoricalApi().getHistorical(
  latitude: 52.52,
  longitude: 13.41,
  startDate: DateTime(2020, 1, 1),
  endDate: DateTime(2020, 12, 31),
  daily: [HistoricalDailyParam.temperature2mMax],
);

final metres = await ElevationApi().getElevation(
  latitude: 27.98,
  longitude: 86.92,
);
```

### Ensembles

Ensemble and seasonal forecasts return one series per member — 40-ish for a
single ICON run, up to 51 for seasonal — and how many depends on the models
requested. They are the one place typed fields cannot work, so their blocks are
keyed by variable instead:

```dart
final runs = await EnsembleApi().getEnsemble(
  latitude: 52.52,
  longitude: 13.41,
  models: [EnsembleModel.iconSeamlessEps],
  hourly: [EnsembleParam.temperature2m],
);

final hourly = runs.hourly!;
hourly(EnsembleParam.temperature2m);              // control run
hourly.member(EnsembleParam.temperature2m, 1);    // first member
hourly.members(EnsembleParam.temperature2m);      // all of them
hourly.memberCount(EnsembleParam.temperature2m);  // 39
```

## Examples

Eight runnable examples live in [`example/`](example/) — air quality, marine,
historical, ensembles, geocoding, error handling and sharing an HTTP client.
Each needs no key and no setup:

```bash
dart run example/example.dart London
dart run example/ensemble_example.dart Berlin
dart run example/historical_example.dart Berlin 2023
```

See [`example/README.md`](example/README.md) for the full list.

## API documentation

Every client links to the endpoint it wraps in its own documentation. Start
from [the Open-Meteo docs](https://open-meteo.com/en/docs) for the meaning of
individual variables.

## License

MIT — see [LICENSE](LICENSE).
