import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';
import 'screens/contacts_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/voice_sos_screen.dart';
import 'screens/live_tracking_screen.dart';
import 'screens/emergency_tips_screen.dart';
import 'screens/fake_call_screen.dart';

void main() {
  runApp(const GuardianXApp());
}

class GuardianXApp extends StatelessWidget {
  const GuardianXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GuardianX',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/home': (_) => const MainShell(),
        '/contacts': (_) => const ContactsScreen(),
        '/notifications': (_) => const NotificationsScreen(),
        '/voice-sos': (_) => const VoiceSosScreen(),
        '/live-tracking': (_) => const LiveTrackingScreen(),
        '/emergency-tips': (_) => const EmergencyTipsScreen(),
        '/fake-call': (_) => const FakeCallScreen(),
      },
    );
  }
}
