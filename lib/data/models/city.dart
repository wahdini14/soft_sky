class City {
  final String name, country;
  final double lat, lon;
  const City(this.name, this.country, this.lat, this.lon);

  factory City.fromGeo(Map<String, dynamic> j) => City(
        j['name'], j['country'] ?? '', 
        (j['latitude'] as num).toDouble(), (j['longitude'] as num).toDouble());

  Map<String, dynamic> toJson() =>
      {'name': name, 'country': country, 'lat': lat, 'lon': lon};
  factory City.fromJson(Map<String, dynamic> j) =>
      City(j['name'], j['country'], j['lat'], j['lon']);

  String get id => '$lat,$lon';
}