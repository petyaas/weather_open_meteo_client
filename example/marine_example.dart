import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

/// Sea state for a coastal point: current waves plus a daily swell outlook.
///
/// Defaults to the North Sea off Sylt. Marine data only exists over water — a
/// coordinate inland returns nulls, so pass sea coordinates.
///
/// Run with `dart run example/marine_example.dart [lat] [lon]`.
Future<void> main(List<String> args) async {
  final latitude = args.length == 2 ? double.parse(args[0]) : 54.54;
  final longitude = args.length == 2 ? double.parse(args[1]) : 8.0;

  final api = MarineApi();

  try {
    final sea = await api.getMarine(
      latitude: latitude,
      longitude: longitude,
      current: [
        MarineHourlyParam.waveHeight,
        MarineHourlyParam.waveDirection,
        MarineHourlyParam.wavePeriod,
        MarineHourlyParam.seaSurfaceTemperature,
      ],
      daily: [
        MarineDailyParam.waveHeightMax,
        MarineDailyParam.swellWaveHeightMax,
        MarineDailyParam.swellWavePeriodMax,
        MarineDailyParam.waveDirectionDominant,
      ],
      forecastDays: 5,
    );

    final now = sea.current;
    if (now?.waveHeight == null) {
      print('No marine data at $latitude, $longitude — is it over water?');
      return;
    }

    final units = sea.currentUnits!;
    print('Sea state at ${sea.latitude}, ${sea.longitude}\n');
    print(
      'Waves   ${now!.waveHeight}${units.waveHeight} '
      'from ${_compass(now.waveDirection)}, '
      'every ${now.wavePeriod}${units.wavePeriod}',
    );
    print(
      'Water   ${now.seaSurfaceTemperature}'
      '${units.seaSurfaceTemperature}\n',
    );

    final daily = sea.daily!;
    print('Outlook:');
    for (var day = 0; day < daily.time.length; day++) {
      final date = daily.time[day];
      print(
        '  ${date.month}/${date.day}  '
        'max ${daily.waveHeightMax?[day]}m  '
        'swell ${daily.swellWaveHeightMax?[day]}m '
        '@ ${daily.swellWavePeriodMax?[day]}s  '
        'from ${_compass(daily.waveDirectionDominant?[day])}',
      );
    }
  } on OpenMeteoException catch (error) {
    print('Failed: ${error.message}');
  } finally {
    api.close();
  }
}

/// Converts a bearing in degrees to a 16-point compass label.
String _compass(double? degrees) {
  if (degrees == null) return '?';
  const points = [
    'N', 'NNE', 'NE', 'ENE', 'E', 'ESE', 'SE', 'SSE', //
    'S', 'SSW', 'SW', 'WSW', 'W', 'WNW', 'NW', 'NNW',
  ];
  return points[(((degrees % 360) / 22.5) + 0.5).floor() % 16];
}
