import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/city.dart';
import '../data/models/weather.dart';
import '../data/services/location_service.dart';
import '../data/services/weather_service.dart';
import '../data/storage/saved_repo.dart';

// ---------- Services ----------
final weatherServiceProvider = Provider<WeatherService>((ref) => WeatherService());
final locationServiceProvider = Provider<LocationService>((ref) => LocationService());

// ---------- Cuaca per kota (Home, Saved, Details) ----------
final weatherProvider = FutureProvider.family<Weather, City>((ref, city) {
  return ref.watch(weatherServiceProvider).fetchWeather(city);
});

// ---------- Kota yang sedang tampil di Home ----------
class CurrentCityNotifier extends Notifier<City> {
  @override
  City build() => const City('Makassar', 'Indonesia', -5.1477, 119.4327);

  void set(City c) => state = c;
}

final currentCityProvider =
    NotifierProvider<CurrentCityNotifier, City>(CurrentCityNotifier.new);

// ---------- Pencarian ----------
class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void set(String v) => state = v;
}

final searchQueryProvider =
    NotifierProvider<SearchQueryNotifier, String>(SearchQueryNotifier.new);

final searchResultsProvider = FutureProvider<List<City>>((ref) async {
  final q = ref.watch(searchQueryProvider).trim();
  if (q.length < 2) return [];

  // Debounce: tunggu 400 ms. Jika query berubah, provider ini dibuang.
  var cancelled = false;
  ref.onDispose(() => cancelled = true);
  await Future.delayed(const Duration(milliseconds: 400));
  if (cancelled) return [];

  return ref.read(weatherServiceProvider).searchCity(q);
});

// ---------- Daftar kota tersimpan (permanen) ----------
abstract class _PersistedCities extends Notifier<List<City>> {
  CityListRepo get repo;
  Future<void> ready = Future.value();

  @override
  List<City> build() {
    ready = _load();
    return [];
  }

  Future<void> _load() async {
    state = await repo.load();
  }
}

class SavedNotifier extends _PersistedCities {
  @override
  CityListRepo get repo => const CityListRepo('saved_cities');

  bool isSaved(City c) => state.contains(c);

  Future<void> toggle(City c) async {
    await ready;
    state = isSaved(c) ? state.where((e) => e != c).toList() : [...state, c];
    await repo.save(state);
  }
}

final savedProvider =
    NotifierProvider<SavedNotifier, List<City>>(SavedNotifier.new);

// ---------- Riwayat pencarian ----------
class RecentNotifier extends _PersistedCities {
  static const maxItems = 8;

  @override
  CityListRepo get repo => const CityListRepo('recent_cities');

  Future<void> add(City c) async {
    await ready;
    state = [c, ...state.where((e) => e != c)].take(maxItems).toList();
    await repo.save(state);
  }

  Future<void> clear() async {
    await ready;
    state = [];
    await repo.save(state);
  }
}

final recentProvider =
    NotifierProvider<RecentNotifier, List<City>>(RecentNotifier.new);
