import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class AudioService {
  static final AudioRecorder _recorder = AudioRecorder();

  static String? _audioPath;

  static Future<String?> startRecording() async {
    try {
      if (!await _recorder.hasPermission()) {
        print("❌ Microphone permission denied");
        return null;
      }

      // GuardianX folder
      final Directory appDir = await getApplicationDocumentsDirectory();

      final Directory audioDir = Directory("${appDir.path}/GuardianX/Audio");

      if (!await audioDir.exists()) {
        await audioDir.create(recursive: true);
      }

      _audioPath =
          "${audioDir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a";

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          sampleRate: 44100,
          bitRate: 128000,
        ),
        path: _audioPath!,
      );

      print("🎤 Recording Started");
      print(_audioPath);

      return _audioPath;
    } catch (e) {
      print(e);
      return null;
    }
  }

  static Future<String?> stopRecording() async {
    try {
      final path = await _recorder.stop();

      if (path == null) {
        print("❌ Recording failed");
        return null;
      }

      final file = File(path);

      if (await file.exists()) {
        print("✅ Recording Saved");
        print("📁 $path");
        print("Size : ${await file.length()} bytes");
      }

      return path;
    } catch (e) {
      print(e);
      return null;
    }
  }

  static Future<bool> isRecording() async {
    return await _recorder.isRecording();
  }
}
