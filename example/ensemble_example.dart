import 'dart:math' as math;

import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

/// Shows forecast uncertainty by reading every ensemble member.
///
/// Each member is the same model run from slightly different starting
/// conditions. Where they agree the forecast is confident; where they fan out
/// it is not. This is the one part of the package that is keyed by variable
/// rather than typed fields — the member count depends on the models requested.
///
/// Run with `dart run example/ensemble_example.dart [city]`.
Future<void> main(List<String> args) async {
  final geocoder = OpenMeteoApi();
  final api = EnsembleApi();

  try {
    final place = await geocoder.findLocation(
      args.isEmpty ? 'Berlin' : args.join(' '),
    );

    final runs = await api.getEnsemble(
      latitude: place.latitude,
      longitude: place.longitude,
      models: [EnsembleModel.iconSeamlessEps],
      hourly: [EnsembleParam.temperature2m],
      forecastDays: 3,
    );

    final hourly = runs.hourly!;
    final members = hourly.members(EnsembleParam.temperature2m);
    final control = hourly(EnsembleParam.temperature2m);

    print('${place.name}, ${place.country}');
    print('${members.length} members over ${hourly.time.length} hours\n');
    print('Spread of the temperature forecast, every 6 hours:\n');
    print('  time              min   mean    max   spread');

    for (var hour = 0; hour < hourly.time.length; hour += 6) {
      // One value per member at this hour.
      final values = [
        for (final member in members)
          if (hour < member.length && member[hour] != null) member[hour]!,
      ];
      if (values.isEmpty) continue;

      final min = values.reduce(math.min);
      final max = values.reduce(math.max);
      final mean = values.reduce((a, b) => a + b) / values.length;
      final time = hourly.time[hour];

      print(
        '  ${time.month}/${time.day} ${_two(time.hour)}:00  '
        '${min.toStringAsFixed(1).padLeft(5)}  '
        '${mean.toStringAsFixed(1).padLeft(5)}  '
        '${max.toStringAsFixed(1).padLeft(5)}   '
        '${_bar(max - min)} ${(max - min).toStringAsFixed(1)}°',
      );
    }

    print(
      '\nThe control run starts at ${control?.first}°, '
      'and the members disagree by up to '
      '${_maxSpread(members).toStringAsFixed(1)}° at some point.',
    );
    print(
      '\nA single member, for comparison: '
      '${hourly.member(EnsembleParam.temperature2m, 1)?.take(3).toList()}',
    );
  } on OpenMeteoException catch (error) {
    print('Failed: ${error.message}');
  } finally {
    geocoder.close();
    api.close();
  }
}

/// Widest disagreement between members at any one hour.
double _maxSpread(List<List<double?>> members) {
  if (members.isEmpty) return 0;
  var widest = 0.0;
  for (var hour = 0; hour < members.first.length; hour++) {
    final values = [
      for (final member in members)
        if (hour < member.length && member[hour] != null) member[hour]!,
    ];
    if (values.length < 2) continue;
    final spread = values.reduce(math.max) - values.reduce(math.min);
    if (spread > widest) widest = spread;
  }
  return widest;
}

String _bar(double spread) => '▁▂▃▄▅▆▇█'[(spread * 1.5).clamp(0, 7).floor()];

String _two(int value) => value.toString().padLeft(2, '0');
