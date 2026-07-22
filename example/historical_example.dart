import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

/// Summarises a past year from the reanalysis archive.
///
/// Shows working with long daily series: totals, extremes and a monthly
/// breakdown. The archive goes back to 1940 but lags roughly five days behind
/// today.
///
/// Run with `dart run example/historical_example.dart [city] [year]`.
Future<void> main(List<String> args) async {
  final city = args.isNotEmpty ? args[0] : 'Berlin';
  final year = args.length > 1 ? int.parse(args[1]) : 2023;

  final geocoder = OpenMeteoApi();
  final api = HistoricalApi();

  try {
    final place = await geocoder.findLocation(city);

    final past = await api.getHistorical(
      latitude: place.latitude,
      longitude: place.longitude,
      startDate: DateTime(year),
      endDate: DateTime(year, 12, 31),
      daily: [
        HistoricalDailyParam.temperature2mMax,
        HistoricalDailyParam.temperature2mMin,
        HistoricalDailyParam.precipitationSum,
      ],
    );

    final daily = past.daily!;
    final highs = daily.temperature2mMax!;
    final lows = daily.temperature2mMin!;
    final rain = daily.precipitationSum!;

    print('${place.name}, ${place.country} in $year');
    print('${daily.time.length} days from the archive\n');

    var hottest = 0, coldest = 0, wettest = 0;
    for (var day = 1; day < daily.time.length; day++) {
      if ((highs[day] ?? -999) > (highs[hottest] ?? -999)) hottest = day;
      if ((lows[day] ?? 999) < (lows[coldest] ?? 999)) coldest = day;
      if ((rain[day] ?? -1) > (rain[wettest] ?? -1)) wettest = day;
    }

    print(
      'Hottest  ${_date(daily.time[hottest])}  '
      '${highs[hottest]}${past.dailyUnits?.temperature2mMax}',
    );
    print(
      'Coldest  ${_date(daily.time[coldest])}  '
      '${lows[coldest]}${past.dailyUnits?.temperature2mMin}',
    );
    print(
      'Wettest  ${_date(daily.time[wettest])}  '
      '${rain[wettest]}${past.dailyUnits?.precipitationSum}',
    );

    final total = rain.whereType<double>().fold(0.0, (sum, mm) => sum + mm);
    print(
      '\nTotal precipitation: ${total.toStringAsFixed(1)}'
      '${past.dailyUnits?.precipitationSum}\n',
    );

    // Mean daily high per month, from the timestamps themselves.
    final sums = List.filled(12, 0.0);
    final counts = List.filled(12, 0);
    for (var day = 0; day < daily.time.length; day++) {
      final high = highs[day];
      if (high == null) continue;
      final month = daily.time[day].month - 1;
      sums[month] += high;
      counts[month]++;
    }

    print('Mean daily high by month:');
    const names = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    for (var month = 0; month < 12; month++) {
      if (counts[month] == 0) continue;
      final mean = sums[month] / counts[month];
      final bar = '█' * (mean.clamp(0, 40) ~/ 2);
      print('  ${names[month]}  ${mean.toStringAsFixed(1).padLeft(5)}  $bar');
    }
  } on OpenMeteoException catch (error) {
    print('Failed: ${error.message}');
  } finally {
    geocoder.close();
    api.close();
  }
}

String _date(DateTime date) =>
    '${date.year}-${_two(date.month)}-${_two(date.day)}';

String _two(int value) => value.toString().padLeft(2, '0');
