import 'api_param.dart';

/// Temperature unit for all temperature values in the response.
enum TemperatureUnit implements ApiParam {
  celsius('celsius'),
  fahrenheit('fahrenheit');

  const TemperatureUnit(this.value);

  @override
  final String value;
}

/// Wind speed unit for all wind speed values in the response.
enum WindSpeedUnit implements ApiParam {
  kmh('kmh'),
  ms('ms'),
  mph('mph'),

  /// Knots.
  kn('kn');

  const WindSpeedUnit(this.value);

  @override
  final String value;
}

/// Precipitation amount unit for all precipitation values in the response.
enum PrecipitationUnit implements ApiParam {
  mm('mm'),
  inch('inch');

  const PrecipitationUnit(this.value);

  @override
  final String value;
}

/// Format used for every timestamp in the response.
///
/// With [TimeFormat.unixtime] all timestamps are UNIX epoch seconds in GMT+0;
/// apply the response's `utcOffsetSeconds` to convert daily values back to
/// local time.
enum TimeFormat implements ApiParam {
  iso8601('iso8601'),
  unixtime('unixtime');

  const TimeFormat(this.value);

  @override
  final String value;
}

/// Strategy used to pick the grid cell that a coordinate is resolved to.
enum CellSelection implements ApiParam {
  /// Default. Prefers grid cells on land with similar elevation.
  land('land'),

  /// Prefers grid cells on sea.
  sea('sea'),

  /// Uses the grid cell closest to the coordinate.
  nearest('nearest');

  const CellSelection(this.value);

  @override
  final String value;
}

/// Length unit for wave heights returned by the marine API.
enum LengthUnit implements ApiParam {
  metric('metric'),
  imperial('imperial');

  const LengthUnit(this.value);

  @override
  final String value;
}
