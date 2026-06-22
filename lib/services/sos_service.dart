import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'firebase_service.dart';
import 'location_service.dart';
import 'audio_service.dart';
import 'tracking_service.dart';

class SOSService {
  static String? currentEmergencyId;

  static Future<void> triggerSOS(BuildContext context) async {
    debugPrint("======================================");
    debugPrint("🚨 SOS ACTIVATED");
    debugPrint("======================================");

    // Show SnackBar
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
          content: Text(
            "🚨 Emergency Detected! SOS Activated",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    // ============================================
    // STEP 1 : Get Current GPS Location
    // ============================================

    Position? position = await LocationService.getCurrentLocation();

    if (position == null) {
      debugPrint("Location not available");
      return;
    }

    debugPrint("Latitude : ${position.latitude}");
    debugPrint("Longitude : ${position.longitude}");

    String mapLink = LocationService.mapsLink(position);

// START RECORDING HERE

    debugPrint("🌍 Google Maps : $mapLink");

// =======================================
// =======================================
// Save Emergency in Firestore
// =======================================

    String? emergencyId = await FirebaseService.createEmergency(
      latitude: position.latitude,
      longitude: position.longitude,
      mapLink: mapLink,
    );

    if (emergencyId == null) {
      debugPrint("❌ Failed to create emergency");
      return;
    }

// Save current emergency id
    currentEmergencyId = emergencyId;

    debugPrint("✅ Emergency ID: $emergencyId");

// =======================================
// Start Live Tracking
// =======================================

    await TrackingService.startTracking(emergencyId);

    debugPrint("📍 Live Tracking Started");

// =======================================
// Start Audio Recording
// =======================================

    String? audioPath = await AudioService.startRecording();

    debugPrint("🎤 Audio Recording Started");
    debugPrint("Audio File: $audioPath");
// =======================================
// Next Steps
// =======================================

// Audio Recording
// Video Recording
// Upload Evidence
// Live Tracking

    // ============================================
    // STEP 2 : Audio Recording
    // ============================================

    debugPrint("======================================");
    debugPrint("✅ SOS WORKFLOW STARTED");
    debugPrint("======================================");
  }
}
