import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/city.dart';
import '../models/weather.dart';

class WeatherService {
  static const _timeout = Duration(seconds: 15);

  /// Cari kota berdasarkan nama (Geocoding API)
  Future<List<City>> searchCity(String query) async {
    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': query,
      'count': '10',
      'language': 'en',
    });
    final res = await http.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Gagal mencari kota (${res.statusCode})');
    }
    final results = (jsonDecode(res.body)['results'] as List?) ?? [];
    return results
        .map((e) => City.fromGeo(e as Map<String, dynamic>))
        .toList();
  }

  /// Ambil cuaca lengkap untuk satu kota (Forecast API)
  Future<Weather> fetchWeather(City city) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '${city.lat}',
      'longitude': '${city.lon}',
      'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,'
          'weather_code,wind_speed_10m,wind_direction_10m,surface_pressure',
      'hourly': 'temperature_2m,weather_code,precipitation_probability,'
          'visibility,uv_index',
      'daily': 'weather_code,temperature_2m_max,temperature_2m_min,'
          'sunrise,sunset,uv_index_max',
      'timezone': 'auto',
      'forecast_days': '7',
    });
    final res = await http.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Gagal memuat cuaca (${res.statusCode})');
    }
    return Weather.fromJson(
        city, jsonDecode(res.body) as Map<String, dynamic>);
  }
}