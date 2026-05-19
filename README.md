# Habit Garden

A Flutter habit tracking app with garden gamification theme.

## Getting Started

### Prerequisites
- Flutter SDK >= 3.2.0
- Dart SDK >= 3.2.0

### Installation

1. Install Flutter: https://docs.flutter.dev/get-started/install

2. Clone and setup:
```bash
cd Habit
flutter pub get
```

3. Generate code (freezed models):
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Run the app:
```bash
flutter run
```

### Project Structure

```
lib/
├── main.dart                 # Entry point
├── app.dart                  # App widget with MaterialApp
├── core/                     # Core utilities
│   ├── constants/            # App constants
│   ├── extensions/           # Dart extensions
│   ├── router/               # GoRouter configuration
│   ├── services/             # Core services
│   └── theme/                # Theme, colors, typography
├── domain/                   # Domain layer
│   └── entities/             # Data models (Freezed)
└── presentation/             # UI layer
    ├── providers/            # Riverpod providers
    ├── screens/              # Screen widgets
    └── widgets/              # Reusable widgets
```

### Features (MVP)
- ✅ Habit CRUD (create, edit, delete)
- ✅ Daily check-in with one-tap completion
- ✅ Streak tracking (current & best)
- ✅ Basic garden visualization
- ✅ Plant growth stages (seed → bloom)
- ✅ Onboarding flow
- ✅ Dark/Light theme support

### Upcoming
- 🌱 Animated garden with Lottie
- 🔗 Habit stacking
- 🤝 Buddy system
- 📊 Advanced statistics
- 🔔 Smart notifications
# HabitGardent
