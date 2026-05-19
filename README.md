# CosmoSnap: The Lost Constellation

Gamified astronomy app for kids and teens (8–15): connect-the-dots constellations, cadet profiles, and Mystery Sky quizzes. Built with Flutter for iOS and Android (iPad-friendly layouts).

## Tech stack

| Layer | Choice |
|-------|--------|
| Framework | Flutter (Dart 3.11+) |
| Canvas / gameplay | `CustomPainter` (no Flame) |
| State | `flutter_riverpod` |
| Local storage | `hive_ce` + `hive_ce_flutter` |
| Audio | `audioplayers` |
| Fonts | `google_fonts` (Orbitron, Plus Jakarta Sans) |

## Project structure

```
lib/
├── main.dart
├── core/
│   ├── theme/
│   ├── constants/
│   ├── audio/
│   └── storage/
├── models/
├── providers/
└── views/
    └── widgets/
```

See [docs/blueprint.MD](docs/blueprint.MD) for the full architecture guide and [docs/STACK_VALIDATION.md](docs/STACK_VALIDATION.md) for stack decisions.

## Getting started

```bash
flutter pub get
flutter run
```

## License

Private project — not published to pub.dev.
