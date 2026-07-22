/// A value that Open-Meteo accepts in a query parameter.
///
/// Every variable, unit and model enum in this package implements this, so
/// request building can join them without caring which endpoint they belong to.
abstract interface class ApiParam {
  /// The value as the Open-Meteo API expects it.
  String get value;
}
