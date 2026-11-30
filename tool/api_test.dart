// ignore_for_file: avoid_print
import 'package:soft_sky/core/utils/weather_code.dart';
import 'package:soft_sky/data/services/weather_service.dart';

Future<void> main() async {
  final service = WeatherService();

  print('Mencari "Makassar"...');
  final cities = await service.searchCity('Makassar');
  for (final c in cities.take(3)) {
    print('  - ${c.name}, ${c.country} (${c.lat}, ${c.lon})');
  }

  final w = await service.fetchWeather(cities.first);
  final cond = conditionFromCode(w.code);
  print('\n${w.city.name}: ${w.temp}° ${labelOf(cond)}');
  print('H ${w.high}°  L ${w.low}°  Feels ${w.feelsLike}°');
  print('Humidity ${w.humidity}%  Wind ${w.windSpeed} km/h ${compass(w.windDir)}');
  print('UV ${w.uv} (${uvLabel(w.uv)})  Rain ${w.rainChance}%  Vis ${w.visibilityKm.toStringAsFixed(1)} km');
  print('Pressure ${w.pressure} hPa');
  print('Hourly: ${w.hours.length} item, Daily: ${w.days.length} item');
  print('Sunrise ${w.today.sunrise}  Sunset ${w.today.sunset}');
}

