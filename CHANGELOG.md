## 1.3.0

15-minute forecasts and a configurable `User-Agent`. Purely additive.

### Added

- `minutely15:` on `getWeatherByCoordinate` and `getWeatherByCityName`, with
  `Minutely15Param` (31 variables, including `lightningPotential`, the solar
  `*Instant` series and ICON-D2 RUC `hail`). The series come back on
  `Weather.minutely15` and their units on `Weather.minutely15Units`.
- `pastMinutely15` and `forecastMinutely15`, the number of 15-minute steps to
  return.
- `userAgent` on every client, sent as the `User-Agent` header so Open-Meteo
  can tell your app apart from other users of this package.

### Changed

- Requests now pass a `headers` map to `http.Client.get`, empty unless
  `userAgent` is set. Tests that stub `get(any())` with mocktail must also
  match `headers: any(named: 'headers')`.

## 1.2.0

Configurable server (#4), and the ensemble and satellite model identifiers
brought in line with the live API.

### Fixed

- 14 `EnsembleModel` and `SatelliteModel` values were rejected by the API with
  a 400 (`Cannot initialize MultiDomains from invalid String value`). Their
  Dart names are unchanged; only the `value` sent to the API is:
  - `EnsembleModel`: `gfs025` → `ncep_gefs025`, `gfs05` → `ncep_gefs05`,
    `aigefs025` → `ncep_aigefs025`, `ecmwfIfs025` → `ecmwf_ifs025_ensemble`,
    `ecmwfAifs025` → `ecmwf_aifs025_ensemble`, `ukmoGlobal20km` →
    `ukmo_global_ensemble_20km`, `ukmoUk2km` → `ukmo_uk_ensemble_2km`,
    `googleWeathernext2` → `google_weathernext2_ensemble`.
  - `SatelliteModel`: `satelliteRadiationDwdMtg` → `dwd_sis_europe_africa_v4`,
    `satelliteRadiationEumetsatMsg` → `eumetsat_lsa_saf_msg`,
    `satelliteRadiationEumetsatIodc` → `eumetsat_lsa_saf_iodc`,
    `satelliteRadiationEumetsatSarah3` → `eumetsat_sarah3`,
    `satelliteRadiationJmaHimawari` → `jma_jaxa_himawari`,
    `satelliteRadiationJmaMtg` → `jma_jaxa_mtg_fci`.
- `homepage` in `pubspec.yaml`.

### Added

- `baseUri` on every client, to use a self-hosted instance or the commercial
  servers instead of the public host (#4). Scheme, port, path prefix and query
  parameters (e.g. `apikey`) are honoured. `OpenMeteoApi` also takes
  `geocodingBaseUri`, since geocoding is a separate service.
- `OpenMeteoClient.endpoint` and `OpenMeteoClient.resolve`, which build request
  URIs against the configured server.
- New ensemble models: `EnsembleModel.ecmwfIfs01` (ECMWF IFS 0.1°),
  `ecmwfIfsEurope`, `ecmwfAifsEurope` and `ncepRrfsConus`.
- New satellite source: `SatelliteModel.noaaGoes19`, covering the Americas.

## 1.1.1

Widens the supported SDK range. No API changes.

### Changed

- Minimum SDK lowered from 3.8.0 to 3.7.0. The previous constraint was also
  wrong: `json_annotation: ^4.12.0` requires Dart 3.9, so `pub get` on 3.8
  could not resolve. Runtime bounds are now `http: ^1.3.0` and
  `json_annotation: ^4.9.0`, both verified at their floor.
- Models regenerated with `json_serializable` 6.9.5, which does not emit
  Dart 3.9 syntax into the committed `.g.dart`. Output only, no field changes.

## 1.1.0

Covers every free Open-Meteo API, not just forecast and geocoding. Purely
additive — nothing from 1.0.0 changes.

### Added

- `HistoricalApi` — ERA5 and friends, reanalysis back to 1940.
- `AirQualityApi` — pollutants, pollen and the European and US indices.
- `MarineApi` — waves, swell, sea surface temperature, ocean currents.
- `FloodApi` — GloFAS river discharge.
- `ClimateApi` — downscaled CMIP6 projections.
- `SatelliteRadiationApi` — solar irradiance, with panel `tilt` and `azimuth`.
- `EnsembleApi` and `SeasonalApi` — per-member forecasts.
- `ElevationApi` — terrain height, one coordinate or up to 100 at once.
- A variable enum per endpoint, each verified against the live API:
  `AirQualityParam`, `MarineHourlyParam`, `MarineDailyParam`, `FloodParam`,
  `ClimateParam`, `SatelliteHourlyParam`, `SatelliteDailyParam`,
  `EnsembleParam`, `SeasonalParam`, `HistoricalHourlyParam`,
  `HistoricalDailyParam` — plus `EnsembleModel`, `ClimateModel`,
  `SatelliteModel`, `AirQualityDomain` and `LengthUnit`.
- `ApiParam`, implemented by every parameter enum, so request building is
  typed rather than stringly.
- `OpenMeteoClient`, the shared base holding the HTTP client, `close()` and the
  error mapping. `OpenMeteoApi` now extends it; its public API is unchanged.
- Per-endpoint exceptions, all still deriving from `OpenMeteoException`.
- Eight runnable examples in `example/`, covering air quality, marine,
  historical, ensembles, geocoding and elevation, error handling and sharing an
  HTTP client across endpoints.

### Notes

- Ensemble and seasonal responses cannot be typed as fields: the API returns
  one series per member (`temperature_2m_member01`…), and the count depends on
  the models requested. `EnsembleSeries` exposes them through `call`, `member`,
  `members` and `memberCount` instead.
- The seasonal API documents a `six_hourly` block, but the server silently
  ignores the parameter and never returns one, so it is not modelled.
- 13 seasonal variable names in Open-Meteo's own documentation are rejected by
  the API. The corrected spellings are used here: `sealevel_pressure_*` →
  `pressure_msl_*`, `reference_evapotranspiration_sum` →
  `et0_fao_evapotranspiration_sum`, `soil_*_0_7cm_mean` →
  `soil_*_0_to_7cm_mean`. `vapour_pressure_deficit_min` does not exist.

## 1.0.0

First stable release. This is a rewrite with a breaking API — see the migration
notes below.

### Breaking

- **Dart 3 required** (`sdk: ^3.8.0`). The old `<3.0.0` constraint made the
  package uninstallable alongside any modern dependency.
- **Pure Dart.** The package no longer depends on the Flutter SDK, so it can be
  used from server-side Dart and CLI tools. Flutter apps are unaffected.
- **Variables are enums instead of untyped string constants.** `hourlyParam`,
  `DailyParam`, `TemperatureInit`, `WindSpeedUnit`, `PrecipitationUnit` and
  `TimeFormat` were classes of `static get` members returning `dynamic`; they
  are now enums with a typed `value`.
  - `TemperatureInit.celsus` → `TemperatureUnit.celsius` (the old name was a
    typo).
  - `hourlyParam` → `HourlyParam` (it did not start with a capital).
- **Model fields are camelCase**, mapped to the API's snake_case names via
  `@JsonKey`: `current_weather` → `current`, `hourly_units` → `hourlyUnits`,
  `generationtime_ms` → `generationTimeMs`, and so on.
- **Variable names follow the current API.** Open-Meteo renamed many variables
  since this package was written: `relativehumidity_2m` →
  `relativeHumidity2m`, `cloudcover` → `cloudCover`, `windspeed_10m` →
  `windSpeed10m`, `weathercode` → `weatherCode`, `freezinglevel_height` →
  `freezingLevelHeight`, `soil_moisture_0_1cm` → `soilMoisture0To1cm`.
- **`current_weather: bool` is replaced by `current: List<CurrentParam>`,**
  matching the API's `current` parameter. `getWeatherByCityName` requests a
  useful default set when nothing is specified.
- **`LocationList` is renamed `Location`** — it modelled a single place, not a
  list. `locationSearch` (which returned only the first of ten results) is
  replaced by `searchLocations`, returning all of them, and `findLocation`,
  returning the best match.
- **Series are typed.** `List<dynamic>?` became `List<double?>?`, and every
  `time`, `sunrise` and `sunset` series is now `DateTime` rather than a raw
  string — including under `TimeFormat.unixtime`.
- **Exceptions carry a reason and share a base class.** All four extend the
  sealed `OpenMeteoException` and expose `message` (the API's own `reason`,
  when it sends one) and the failing `uri`. `WeatherNotFoundFailure` is gone;
  `WeatherResponseFailure` is new.
- **`Forecast` is removed.** It was a request-shaped model that nothing used.

### Added

- Parameters added to the API since 0.0.3: `forecastDays`, `models`,
  `cellSelection`, plus `startDate`/`endDate` as `DateTime`.
- New variables: `precipitationProbability`, `isDay`, `uvIndexMax`,
  `uvIndexClearSkyMax`, `sunshineDuration`, `daylightDuration`, `cape`,
  `globalTiltedIrradiance`, `temperature2mMean`, and the
  `precipitationProbability{Max,Min,Mean}` daily aggregations.
- `*Units` companions for every block, so the unit of each value is available
  alongside it.
- `Location` now exposes `country`, `countryCode`, `admin1`, `admin2`,
  `timezone`, `population`, `elevation` and `featureCode`.
- `searchLocations` takes a `language` for localised place names.
- `OpenMeteoApi.close()`, which closes the client only if the package created
  it.

### Fixed

- `hourlyParam.et0_fao_evapotranspiration` returned itself instead of its
  backing field, recursing until the stack overflowed.
- `DailyParam.sunrwindspeed_10m_maxise` was a corrupted name whose value was
  the equally corrupted `'_sunrwindspeed_10m_maxise'`; the variable it stood
  for, `wind_speed_10m_max`, was missing entirely. It is now
  `DailyParam.windSpeed10mMax`. The matching `DailyUnits` field had the same
  corruption.
- `HourlyWeather.showsoil_moisture_1_3cmers` is now `soilMoisture1To3cm`.
- `toJson()` returned a map containing model instances rather than nested maps,
  so `Weather.fromJson(weather.toJson())` threw.
- Unset parameters are now omitted from the request instead of being sent
  empty — previously every request carried `start_date=`, `end_date=` and a
  valueless `hourly`/`daily` even when nothing was asked for.
- Transport failures and malformed bodies now surface as package exceptions
  rather than escaping as raw `ClientException` or `FormatException`.

## 0.0.3

add documentation
