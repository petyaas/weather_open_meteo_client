import 'package:weather_open_meteo_client/weather_open_meteo_client.dart';

/// Prints the current conditions and a three day forecast for a city.
///
/// Run with `dart run example/example.dart [city]`.
Future<void> main(List<String> args) async {
  final city = args.isEmpty ? 'London' : args.join(' ');
  final api = OpenMeteoApi();

  try {
    final place = await api.findLocation(city);
    print(
      '${place.name}, ${place.admin1 ?? ''} ${place.country} '
      '(${place.latitude}, ${place.longitude})\n',
    );

    final weather = await api.getWeatherByCoordinate(
      latitude: place.latitude,
      longitude: place.longitude,
      current: [
        CurrentParam.temperature2m,
        CurrentParam.apparentTemperature,
        CurrentParam.relativeHumidity2m,
        CurrentParam.weatherCode,
        CurrentParam.windSpeed10m,
      ],
      daily: [
        DailyParam.weatherCode,
        DailyParam.temperature2mMax,
        DailyParam.temperature2mMin,
        DailyParam.precipitationProbabilityMax,
        DailyParam.sunrise,
        DailyParam.sunset,
      ],
      forecastDays: 3,
    );

    final now = weather.current!;
    final units = weather.currentUnits!;
    print('Now (${weather.timezone}):');
    print(
      '  ${now.temperature2m}${units.temperature2m}, '
      'feels like ${now.apparentTemperature}${units.apparentTemperature}',
    );
    print('  ${_describe(now.weatherCode)}');
    print(
      '  humidity ${now.relativeHumidity2m}${units.relativeHumidity2m}, '
      'wind ${now.windSpeed10m}${units.windSpeed10m}\n',
    );

    final daily = weather.daily!;
    final dailyUnits = weather.dailyUnits!;
    print('Forecast:');
    for (var day = 0; day < daily.time.length; day++) {
      final date = daily.time[day];
      final sunrise = daily.sunrise?[day];
      final sunset = daily.sunset?[day];
      print(
        '  ${date.year}-${_two(date.month)}-${_two(date.day)}  '
        '${daily.temperature2mMin?[day]}–${daily.temperature2mMax?[day]}'
        '${dailyUnits.temperature2mMax}  '
        'rain ${daily.precipitationProbabilityMax?[day]}%  '
        '${_describe(daily.weatherCode?[day])}',
      );
      if (sunrise != null && sunset != null) {
        print(
          '              sunrise ${_two(sunrise.hour)}:${_two(sunrise.minute)}'
          '  sunset ${_two(sunset.hour)}:${_two(sunset.minute)}',
        );
      }
    }
  } on LocationNotFoundFailure catch (error) {
    print(error.message);
  } on OpenMeteoException catch (error) {
    print('Request failed: ${error.message}');
  } finally {
    api.close();
  }
}

String _two(int value) => value.toString().padLeft(2, '0');

/// Maps a WMO weather code to a short description.
String _describe(int? code) => switch (code) {
  0 => 'clear sky',
  1 || 2 || 3 => 'partly cloudy',
  45 || 48 => 'fog',
  51 || 53 || 55 => 'drizzle',
  56 || 57 => 'freezing drizzle',
  61 || 63 || 65 => 'rain',
  66 || 67 => 'freezing rain',
  71 || 73 || 75 || 77 => 'snow',
  80 || 81 || 82 => 'rain showers',
  85 || 86 => 'snow showers',
  95 || 96 || 99 => 'thunderstorm',
  _ => 'unknown',
};
