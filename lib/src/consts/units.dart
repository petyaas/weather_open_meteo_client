/// Temperature unit for all temperature values in the response.
enum TemperatureUnit {
  celsius('celsius'),
  fahrenheit('fahrenheit');

  const TemperatureUnit(this.value);

  /// The value as the Open-Meteo API expects it.
  final String value;
}

/// Wind speed unit for all wind speed values in the response.
enum WindSpeedUnit {
  kmh('kmh'),
  ms('ms'),
  mph('mph'),

  /// Knots.
  kn('kn');

  const WindSpeedUnit(this.value);

  /// The value as the Open-Meteo API expects it.
  final String value;
}

/// Precipitation amount unit for all precipitation values in the response.
enum PrecipitationUnit {
  mm('mm'),
  inch('inch');

  const PrecipitationUnit(this.value);

  /// The value as the Open-Meteo API expects it.
  final String value;
}

/// Format used for every timestamp in the response.
///
/// With [TimeFormat.unixtime] all timestamps are UNIX epoch seconds in GMT+0;
/// apply the response's `utcOffsetSeconds` to convert daily values back to
/// local time.
enum TimeFormat {
  iso8601('iso8601'),
  unixtime('unixtime');

  const TimeFormat(this.value);

  /// The value as the Open-Meteo API expects it.
  final String value;
}

/// Strategy used to pick the grid cell that a coordinate is resolved to.
enum CellSelection {
  /// Default. Prefers grid cells on land with similar elevation.
  land('land'),

  /// Prefers grid cells on sea.
  sea('sea'),

  /// Uses the grid cell closest to the coordinate.
  nearest('nearest');

  const CellSelection(this.value);

  /// The value as the Open-Meteo API expects it.
  final String value;
}
