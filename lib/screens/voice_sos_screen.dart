import 'package:flutter/material.dart';
import 'dart:math';

import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../services/speech_service.dart';
import '../services/sos_service.dart';
import '../services/audio_service.dart';
import '../services/firebase_service.dart';

class VoiceSosScreen extends StatefulWidget {
  const VoiceSosScreen({super.key});

  @override
  State<VoiceSosScreen> createState() => _VoiceSosScreenState();
}

class _VoiceSosScreenState extends State<VoiceSosScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  final SpeechService _speechService = SpeechService();

  String _status = "Tap Start Listening";
  String _recognizedText = "";

  bool _isListening = false;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();

    _initializeSpeech();
  }

  Future<void> _initializeSpeech() async {
    bool available = await _speechService.initialize();

    if (!available && mounted) {
      setState(() {
        _status = "Speech Recognition Not Available";
      });
    }
  }

  Future<void> _startListening() async {
    if (_isListening) return;

    setState(() {
      _status = "Listening...";
      _recognizedText = "";
      _isListening = true;
    });

    await _speechService.startListening(
      onResult: (text) {
        setState(() {
          _recognizedText = text;
        });

        final command = text.toLowerCase();

        if (command.contains("help me") ||
            command.contains("emergency") ||
            command.contains("save me") ||
            command.contains("i am in danger")) {
          _speechService.stopListening();

          setState(() {
            _status = "Emergency Activated";
            _isListening = false;
          });

          SOSService.triggerSOS(context);
        }
      },
    );
  }

  Future<void> _stopListening() async {
    await _speechService.stopListening();

    String? audioPath = await AudioService.stopRecording();
    print(audioPath);

    setState(() {
      _status = "Stopped";
      _isListening = false;
    });
    if (audioPath != null && SOSService.currentEmergencyId != null) {
      await FirebaseService.updateAudioPath(
        emergencyId: SOSService.currentEmergencyId!,
        audioPath: audioPath,
      );
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _speechService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          "Voice SOS",
          style: AppText.h3,
        ),
      ),
      body: AmbientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 30),
                AnimatedBuilder(
                  animation: _ctrl,
                  builder: (context, _) {
                    return Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.primaryGradient,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(
                              0.25 + 0.15 * sin(_ctrl.value * 2 * pi),
                            ),
                            blurRadius: 40,
                            spreadRadius: 6,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.mic_rounded,
                        color: Colors.white,
                        size: 60,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 25),
                Text(
                  _status,
                  style: AppText.h2,
                ),
                const SizedBox(height: 12),
                Text(
                  _recognizedText.isEmpty
                      ? "Waiting for voice..."
                      : _recognizedText,
                  textAlign: TextAlign.center,
                  style: AppText.body,
                ),
                const SizedBox(height: 25),
                SizedBox(
                  height: 50,
                  width: 220,
                  child: AnimatedBuilder(
                    animation: _ctrl,
                    builder: (context, _) => CustomPaint(
                      painter: _WavePainter(_ctrl.value),
                    ),
                  ),
                ),
                const SizedBox(height: 35),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.mic),
                    label: const Text("Start Listening"),
                    onPressed: _startListening,
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.stop),
                    label: const Text("Stop Listening"),
                    onPressed: _stopListening,
                  ),
                ),
                const SizedBox(height: 30),
                GlassCard(
                  child: Column(
                    children: [
                      Text(
                        "Supported Commands",
                        style: AppText.h3,
                      ),
                      const SizedBox(height: 15),
                      const Text("• Help me"),
                      const Text("• Emergency"),
                      const Text("• Save me"),
                      const Text("• I am in danger"),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                GlassCard(
                  child: Text(
                    "When one of these commands is detected, GuardianX automatically triggers the SOS workflow.",
                    textAlign: TextAlign.center,
                    style: AppText.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final double t;

  _WavePainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.secondary
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    const bars = 24;

    final barWidth = size.width / bars;

    for (int i = 0; i < bars; i++) {
      final phase = (i / bars) * 2 * pi;

      final h = (sin(t * 2 * pi + phase) + 1) / 2 * size.height * 0.8 + 4;

      final x = i * barWidth + barWidth / 2;

      canvas.drawLine(
        Offset(x, size.height / 2 - h / 2),
        Offset(x, size.height / 2 + h / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
