# GuardianX — Flutter Frontend

A complete, runnable Flutter UI for the GuardianX women-safety app, built to the
design brief: glassmorphism cards, Material 3, Sky Blue → Cyan gradient, Coral
Red SOS, Poppins typography, soft white background.

This is a **frontend-only demo**. There is no backend — all data lives in
`lib/models/demo_data.dart` and all "real" integrations (maps, voice
recognition, push notifications, cloud upload) are stubbed with clearly
commented placeholders so you can drop in real packages/APIs later.

## Run it

```bash
flutter pub get
flutter run
```

Requires Flutter 3.19+ / Dart 3.3+ (uses Dart records).

## Project structure

```
lib/
  main.dart                     # MaterialApp + named routes
  theme/
    app_theme.dart              # Colors, gradients, text styles, shadows, radii
  widgets/
    glass_card.dart             # GlassCard, AmbientBackground, StatusChip
    sos_button.dart             # Animated pulsing SOS button (home + confirm sheet)
    bottom_nav.dart             # Glass Material 3 bottom navigation
  models/
    demo_data.dart              # Mock contacts, evidence, activity, timeline
  screens/
    login_screen.dart           # Email/password, Google, Phone, Forgot/Register
    main_shell.dart             # Tab shell: Home / Journey / Evidence / Profile + SOS FAB
    home_screen.dart            # Dashboard: status, SOS, quick actions, tracking, activity
    journey_screen.dart         # Map placeholder, ETA/speed/safety score, start/stop/share
    evidence_screen.dart        # Grid of audio/video/image evidence, search & filter
    contacts_screen.dart        # Emergency contacts list (call/sms/edit/delete)
    profile_screen.dart         # Profile info + settings list + logout
    notifications_screen.dart   # SOS event timeline (Sent → Police → Family → Closed)
    voice_sos_screen.dart       # Animated mic + voice waveform + status states
    live_tracking_screen.dart   # You / Police / Family markers, distance & ETA
    emergency_tips_screen.dart  # Self defence, police, numbers, travel tips, medical
    fake_call_screen.dart       # Simulated incoming-call UI
```

## What's mocked vs. what's real

| Feature | This build | To make production-ready |
|---|---|---|
| Maps (Journey / Live Tracking) | `CustomPainter` route/markers | `google_maps_flutter` + Maps API key |
| Voice SOS recognition | Timed fake state changes | `speech_to_text` + wake-word detection |
| Location / battery / network stats | Static demo values | `geolocator`, `battery_plus`, `connectivity_plus` |
| Contacts, evidence, timeline | `demo_data.dart` | Firebase/REST backend |
| Auth (Google/Phone) | Navigates straight to `/home` | `firebase_auth` or your auth provider |
| Cloud upload status | Boolean flag on each item | Real upload pipeline + progress |

## Design tokens

All values are centralized in `lib/theme/app_theme.dart` — colors, the
Sky Blue → Cyan gradient, the Coral Red SOS gradient, 20px card radius,
glass fill/border, floating shadows, and the Poppins text scale. Change a
value once there and it propagates everywhere.
