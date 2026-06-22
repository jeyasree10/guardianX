import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static Future<String?> createEmergency({
    required double latitude,
    required double longitude,
    required String mapLink,
  }) async {
    try {
      DocumentReference doc = await _firestore.collection("emergencies").add({
        "userId": "TEMP_USER",
        "latitude": latitude,
        "longitude": longitude,
        "mapLink": mapLink,
        "status": "ACTIVE",
        "timestamp": FieldValue.serverTimestamp(),
        "audioUrl": "",
        "videoUrl": "",
      });

      print("Emergency Created");
      print(doc.id);

      return doc.id;
    } catch (e) {
      print(e);
      return null;
    }
  }

  static Future<void> updateLocation({
    required String emergencyId,
    required double latitude,
    required double longitude,
  }) async {
    await _firestore.collection("emergencies").doc(emergencyId).update({
      "latitude": latitude,
      "longitude": longitude,
    });
  }

  static Future<void> closeEmergency(String emergencyId) async {
    await _firestore.collection("emergencies").doc(emergencyId).update({
      "status": "RESOLVED",
      "resolvedAt": FieldValue.serverTimestamp(),
    });
  }

  static Future<void> updateAudioPath({
    required String emergencyId,
    required String audioPath,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection("emergencies")
          .doc(emergencyId)
          .update({
        "audioPath": audioPath,
      });

      print("✅ Audio path saved to Firestore");
    } catch (e) {
      print(e);
    }
  }

  static Future<void> updateVideoPath({
    required String emergencyId,
    required String videoPath,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection("emergencies")
          .doc(emergencyId)
          .update({
        "videoPath": videoPath,
      });

      print("✅ Video path saved");
    } catch (e) {
      print(e);
    }
  }
}
