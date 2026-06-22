import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechService {
  final SpeechToText _speech = SpeechToText();

  bool isInitialized = false;
  bool isListening = false;

  // Emergency Keywords
  final List<String> emergencyWords = [
    "help",
    "help me",
    "emergency",
    "save me",
    "i am in danger",
    "danger",
    "sos",
    "police",
    "please help",
    "someone help",
    "attack",
    "kidnap",
  ];

  /// Initialize Speech Recognition
  Future<bool> initialize() async {
    try {
      isInitialized = await _speech.initialize(
        onStatus: (status) {
          debugPrint("STATUS : $status");

          if (status == "done" || status == "notListening") {
            isListening = false;
          }
        },
        onError: (error) {
          debugPrint("ERROR : ${error.errorMsg}");
          isListening = false;
        },
      );

      debugPrint("Speech Initialized : $isInitialized");

      return isInitialized;
    } catch (e) {
      debugPrint("Initialization Error : $e");
      return false;
    }
  }

  /// Start Listening
  Future<void> startListening({
    required Function(String) onResult,
  }) async {
    if (!isInitialized) {
      bool ok = await initialize();

      if (!ok) {
        debugPrint("Speech initialization failed");
        return;
      }
    }

    if (isListening) return;

    isListening = true;

    await _speech.listen(
      listenMode: ListenMode.confirmation,
      partialResults: true,
      cancelOnError: true,
      localeId: "en_US",
      onResult: (result) {
        final spokenText = result.recognizedWords.toLowerCase().trim();

        debugPrint("Recognized : $spokenText");

        onResult(spokenText);

        for (String word in emergencyWords) {
          if (spokenText.contains(word)) {
            debugPrint("Emergency Keyword Detected : $word");

            stopListening();

            break;
          }
        }
      },
    );
  }

  /// Stop Listening
  Future<void> stopListening() async {
    if (!isListening) return;

    await _speech.stop();

    isListening = false;

    debugPrint("Listening Stopped");
  }

  /// Cancel Listening
  Future<void> cancelListening() async {
    await _speech.cancel();

    isListening = false;

    debugPrint("Listening Cancelled");
  }

  void dispose() {
    _speech.cancel();
  }
}
