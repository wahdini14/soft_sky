import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/city.dart';

/// Menyimpan daftar kota ke SharedPreferences dengan key tertentu.
class CityListRepo {
  final String key;
  const CityListRepo(this.key);

  Future<List<City>> load() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getStringList(key) ?? [];
    return raw
        .map((e) => City.fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<City> list) async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList(key, list.map((c) => jsonEncode(c.toJson())).toList());
  }
}
