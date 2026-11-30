import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:soft_sky/data/models/city.dart';
import 'package:soft_sky/providers/providers.dart';

void main() {
  const city = City('Makassar', 'Indonesia', -5.14, 119.41);

  test('toggle simpan dan hapus kota favorit', () async {
    SharedPreferences.setMockInitialValues({});
    final c = ProviderContainer();
    addTearDown(c.dispose);

    c.read(savedProvider); // memicu build
    await c.read(savedProvider.notifier).toggle(city);
    expect(c.read(savedProvider), [city]);

    await c.read(savedProvider.notifier).toggle(city);
    expect(c.read(savedProvider), isEmpty);
  });

  test('riwayat tidak duplikat dan bisa dihapus', () async {
    SharedPreferences.setMockInitialValues({});
    final c = ProviderContainer();
    addTearDown(c.dispose);

    c.read(recentProvider);
    await c.read(recentProvider.notifier).add(city);
    await c.read(recentProvider.notifier).add(city);
    expect(c.read(recentProvider).length, 1);

    await c.read(recentProvider.notifier).clear();
    expect(c.read(recentProvider), isEmpty);
  });
}
