import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

/// Air quality now and over the next two days, with pollen counts.
///
/// Run with `dart run example/air_quality_example.dart [city]`.
Future<void> main(List<String> args) async {
  final geocoder = OpenMeteoApi();
  final api = AirQualityApi();

  try {
    final place = await geocoder.findLocation(
      args.isEmpty ? 'Berlin' : args.join(' '),
    );

    final air = await api.getAirQuality(
      latitude: place.latitude,
      longitude: place.longitude,
      current: [
        AirQualityParam.europeanAqi,
        AirQualityParam.usAqi,
        AirQualityParam.pm25,
        AirQualityParam.pm10,
        AirQualityParam.ozone,
        AirQualityParam.nitrogenDioxide,
      ],
      hourly: [
        AirQualityParam.birchPollen,
        AirQualityParam.grassPollen,
        AirQualityParam.ragweedPollen,
      ],
      forecastDays: 2,
    );

    final now = air.current!;
    final units = air.currentUnits!;

    print('${place.name}, ${place.country}\n');
    print('European AQI ${now.europeanAqi}  (${_band(now.europeanAqi)})');
    print('US AQI       ${now.usAqi}\n');
    print('PM2.5  ${now.pm25}${units.pm25}');
    print('PM10   ${now.pm10}${units.pm10}');
    print('Ozone  ${now.ozone}${units.ozone}');
    print('NO2    ${now.nitrogenDioxide}${units.nitrogenDioxide}\n');

    // Pollen is a plain hourly series; take the peak over the period.
    final hourly = air.hourly!;
    for (final (name, series) in [
      ('Birch', hourly.birchPollen),
      ('Grass', hourly.grassPollen),
      ('Ragweed', hourly.ragweedPollen),
    ]) {
      final peak = _peak(series);
      print(
        peak == null
            ? '$name pollen: not forecast here'
            : '$name pollen peaks at $peak ${air.hourlyUnits?.birchPollen}',
      );
    }
  } on OpenMeteoException catch (error) {
    print('Failed: ${error.message}');
  } finally {
    geocoder.close();
    api.close();
  }
}

/// Highest non-null value in a series, or null if there is no data.
double? _peak(List<double?>? series) {
  final values = series?.whereType<double>();
  if (values == null || values.isEmpty) return null;
  return values.reduce((a, b) => a > b ? a : b);
}

/// The European AQI band a value falls into.
String _band(int? aqi) => switch (aqi) {
  null => 'unknown',
  <= 20 => 'good',
  <= 40 => 'fair',
  <= 60 => 'moderate',
  <= 80 => 'poor',
  <= 100 => 'very poor',
  _ => 'extremely poor',
};
