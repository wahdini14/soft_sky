class City {
  final String name;
  final String country;
  final double lat;
  final double lon;

  const City(this.name, this.country, this.lat, this.lon);

  /// Dari respons Geocoding API
  factory City.fromGeo(Map<String, dynamic> j) => City(
        j['name'] as String,
        (j['country'] as String?) ?? '',
        (j['latitude'] as num).toDouble(),
        (j['longitude'] as num).toDouble(),
      );

  /// Untuk disimpan di SharedPreferences
  Map<String, dynamic> toJson() =>
      {'name': name, 'country': country, 'lat': lat, 'lon': lon};

  factory City.fromJson(Map<String, dynamic> j) => City(
        j['name'] as String,
        j['country'] as String,
        (j['lat'] as num).toDouble(),
        (j['lon'] as num).toDouble(),
      );

  /// ID unik, dipakai untuk cek apakah kota sudah disimpan
  String get id => '${lat.toStringAsFixed(2)},${lon.toStringAsFixed(2)}';

  @override
  bool operator ==(Object other) => other is City && other.id == id;

  @override
  int get hashCode => id.hashCode;
}