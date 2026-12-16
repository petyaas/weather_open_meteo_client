# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A **pure Dart** package (`weather_open_meteo_client`) wrapping the free
[Open-Meteo API](https://open-meteo.com/). No API key is required. It has no
Flutter dependency — do not add one; Flutter apps consume it as a plain Dart
package. `example/example.dart` is a runnable CLI demo, not a separate package.

## Commands

```bash
dart pub get
dart test                                      # runs test/
dart test test/models_test.dart                # single file
dart test --plain-name 'parses a full result'  # single test
dart analyze                                   # lints/recommended + strict casts
dart format .

# Regenerate *.g.dart after touching any @JsonSerializable model
dart run build_runner build

dart run example/example.dart London           # live smoke test against the API
```

## Architecture

Public surface is `lib/weather_open_meteo_client.dart`, re-exporting four
barrels: `src/api/open_meteo_api.dart`, `src/api/exceptions.dart`,
`src/consts/api_consts.dart` and `src/model/models.dart`. Anything new that
should be public must be reachable from one of those — `src/` is otherwise
private by pub convention.

`OpenMeteoApi` (`lib/src/api/open_meteo_api.dart`) holds all HTTP logic and is
the only entry point. Its optional `http.Client` constructor argument is the
seam the tests mock through (mocktail; `getJson` always passes `headers:`,
so stubs must match `get(any(), headers: any(named: 'headers'))`); `close()` deliberately only closes a
client the class created itself. All public hosts live in
`src/consts/endpoints.dart`; build request URIs with `endpoint(...)` (or
`OpenMeteoClient.resolve` for a second server), never `Uri.https` directly, or
the `baseUri` override for self-hosted servers is silently bypassed. Geocoding
has its own `geocodingBaseUri` and does not fall back to `baseUri`.

Model identifiers (`EnsembleModel`, `SatelliteModel`, ...) must be the raw
values of `MultiDomains` in the server's `ForecastapiController.swift` — the
docs site shows only display names. 1.1 shipped guessed names that the API
rejected with a 400; verify new ones with a live request.

- `getWeatherByCoordinate(...)` → `api.open-meteo.com/v1/forecast` → `Weather`
- `searchLocations` / `findLocation` → `geocoding-api.open-meteo.com/v1/search`
- `getWeatherByCityName` geocodes, then delegates to `getWeatherByCoordinate`

All request parameters are built inline in `getWeatherByCoordinate` with
`if (x != null)` map entries, so unset parameters are absent rather than empty.
`getWeatherByCityName` duplicates the parameter list to forward it — adding a
parameter means touching both.

### Variable enums

`src/consts/` defines the API's vocabularies as **enums with a `value`**
(`HourlyParam`, `DailyParam`, `CurrentParam`, `Minutely15Param`, `TemperatureUnit`,
`WindSpeedUnit`, `PrecipitationUnit`, `TimeFormat`, `CellSelection`).
`Timezone` is deliberately *not* an enum — the API accepts any IANA name, so it
is an `abstract final class` of `String` constants and the parameter takes a
plain `String`.

Enum values must match the **current** Open-Meteo names (`wind_speed_10m`,
`weather_code`, `relative_humidity_2m`), not the pre-2023 ones the API still
accepts for compatibility (`windspeed_10m`, `weathercode`). A model field's name
must correspond to the enum that requests it, or a requested variable silently
parses as `null`.

### Models

`lib/src/model/` holds `json_annotation` classes with committed `.g.dart` parts.
Fields are camelCase with an explicit `@JsonKey(name: 'snake_case')` wherever
they differ — `FieldRename.snake` cannot produce `temperature_2m` from
`temperature2m`, so do not switch to it.

`build.yaml` sets `explicit_to_json: true` (without it `Weather.toJson()` leaks
model instances into the returned map and round-tripping throws) and
`include_if_null: false`.

Series types matter: numeric series are `List<double?>?` because the API
interleaves nulls and returns integers where a double is expected —
json_serializable emits `(e as num?)?.toDouble()`, which tolerates both. `int?`
is used only for `weatherCode` and `isDay`.

`src/model/converters.dart` decodes every timestamp into `DateTime` via
`TimeConverter` and friends, so the model type does not change with
`TimeFormat`. Unix timestamps decode as UTC, ISO8601 as local wall time.
`sunrise`/`sunset` use the nullable variants since a polar day has neither.

Most fields are nullable because which blocks and variables come back depends
entirely on what the request asked for.

### Regenerating models

`lib/src/model/{hourly,daily,current,minutely15}_{weather,units}.dart` were generated from
the API's variable lists by a scratch script rather than typed by hand — the
0.0.3 code had corrupted field names (`showsoil_moisture_1_3cmers`,
`sunrwindspeed_10m_maxise`) from manual transcription. When Open-Meteo adds
variables, add them to both the enum and the matching model + units class, and
keep the two in sync.

`json_serializable` is deliberately pinned to `>=6.9.0 <6.10.0`. From 6.10 the
generator emits null-aware elements (`'timezone': ?instance.timezone`) into the
committed `.g.dart`, which is Dart 3.9 syntax — regenerating with a newer
version raises the package's minimum SDK from 3.7 to 3.9 (and fails outright
while `environment.sdk` still allows less, because the formatter cannot parse
its own output). Lift the pin only together with `environment.sdk`.
