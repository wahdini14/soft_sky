import 'city.dart';

class HourWeather {
  final DateTime time;
  final double temp;
  final int code;
  final int rainChance;
  final double visibilityKm;
  final double uv;

  const HourWeather({
    required this.time,
    required this.temp,
    required this.code,
    required this.rainChance,
    required this.visibilityKm,
    required this.uv,
  });
}

class DayWeather {
  final DateTime date;
  final int code;
  final double max;
  final double min;
  final DateTime sunrise;
  final DateTime sunset;
  final double uvMax;

  const DayWeather({
    required this.date,
    required this.code,
    required this.max,
    required this.min,
    required this.sunrise,
    required this.sunset,
    required this.uvMax,
  });
}

class Weather {
  final City city;
  final DateTime time;
  final double temp;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final int windDir;
  final double pressure;
  final int code;
  final List<HourWeather> hours; // 24 jam ke depan, mulai jam sekarang
  final List<DayWeather> days; // 7 hari, hari ini di index 0

  const Weather({
    required this.city,
    required this.time,
    required this.temp,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.windDir,
    required this.pressure,
    required this.code,
    required this.hours,
    required this.days,
  });

  DayWeather get today => days.first;
  double get high => today.max;
  double get low => today.min;

  // Data per jam yang tidak ada di "current", diambil dari jam sekarang
  int get rainChance => hours.isEmpty ? 0 : hours.first.rainChance;
  double get uv => hours.isEmpty ? 0 : hours.first.uv;
  double get visibilityKm => hours.isEmpty ? 0 : hours.first.visibilityKm;

  factory Weather.fromJson(City city, Map<String, dynamic> j) {
    final cur = j['current'] as Map<String, dynamic>;
    final h = j['hourly'] as Map<String, dynamic>;
    final d = j['daily'] as Map<String, dynamic>;

    double n(List l, int i) => (l[i] as num?)?.toDouble() ?? 0;

    // --- Hourly: potong 24 jam mulai dari jam sekarang ---
    final now = DateTime.parse(cur['time'] as String);
    final hourStart = DateTime(now.year, now.month, now.day, now.hour);
    final hTimes =
        (h['time'] as List).map((e) => DateTime.parse(e as String)).toList();
    var start = hTimes.indexWhere((t) => !t.isBefore(hourStart));
    if (start < 0) start = 0;
    final end = (start + 24).clamp(0, hTimes.length);

    final hours = [
      for (var i = start; i < end; i++)
        HourWeather(
          time: hTimes[i],
          temp: n(h['temperature_2m'], i),
          code: n(h['weather_code'], i).round(),
          rainChance: n(h['precipitation_probability'], i).round(),
          visibilityKm: n(h['visibility'], i) / 1000, // meter ke km
          uv: n(h['uv_index'], i),
        ),
    ];

    // --- Daily ---
    final dTimes = d['time'] as List;
    final days = [
      for (var i = 0; i < dTimes.length; i++)
        DayWeather(
          date: DateTime.parse(dTimes[i] as String),
          code: n(d['weather_code'], i).round(),
          max: n(d['temperature_2m_max'], i),
          min: n(d['temperature_2m_min'], i),
          sunrise: DateTime.parse(d['sunrise'][i] as String),
          sunset: DateTime.parse(d['sunset'][i] as String),
          uvMax: n(d['uv_index_max'], i),
        ),
    ];

    return Weather(
      city: city,
      time: now,
      temp: (cur['temperature_2m'] as num).toDouble(),
      feelsLike: (cur['apparent_temperature'] as num).toDouble(),
      humidity: (cur['relative_humidity_2m'] as num).round(),
      windSpeed: (cur['wind_speed_10m'] as num).toDouble(),
      windDir: (cur['wind_direction_10m'] as num).round(),
      pressure: (cur['surface_pressure'] as num).toDouble(),
      code: (cur['weather_code'] as num).round(),
      hours: hours,
      days: days,
    );
  }
}