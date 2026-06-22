import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';

class TrackingService {
  static StreamSubscription<Position>? _subscription;

  static Future<void> startTracking(String emergencyId) async {
    _subscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 5,
      ),
    ).listen((Position position) async {
      await FirebaseFirestore.instance
          .collection("emergencies")
          .doc(emergencyId)
          .collection("tracking")
          .add({
        "latitude": position.latitude,
        "longitude": position.longitude,
        "timestamp": FieldValue.serverTimestamp(),
      });

      print("📍 Location Updated");
    });
  }

  static Future<void> stopTracking() async {
    await _subscription?.cancel();
    _subscription = null;

    print("🛑 Tracking Stopped");
  }
}
