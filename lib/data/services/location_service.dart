import 'package:geolocator/geolocator.dart';
import '../models/city.dart';

class LocationService {
  /// Mengembalikan lokasi pengguna sebagai City. Melempar Exception jika gagal.
  Future<City> currentCity() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw Exception('GPS belum aktif. Aktifkan lokasi di pengaturan HP.');
    }

    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      throw Exception('Izin lokasi ditolak.');
    }

    final pos = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.low),
    );
    return City('My Location', '', pos.latitude, pos.longitude);
  }
}
