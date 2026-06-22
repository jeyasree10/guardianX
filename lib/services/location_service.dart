import 'package:geolocator/geolocator.dart';

class LocationService {
  /// Request location permission
  static Future<bool> requestPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  /// Get Current GPS
  static Future<Position?> getCurrentLocation() async {
    bool ok = await requestPermission();

    if (!ok) {
      return null;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.best,
    );

    return position;
  }

  /// Google Maps Link
  static String mapsLink(Position position) {
    return "https://www.google.com/maps/search/?api=1&query=${position.latitude},${position.longitude}";
  }
}
