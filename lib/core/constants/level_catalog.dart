import '../../models/constellation.dart';

/// Starter levels shipped with the app. Coordinates are relative (0.0–1.0).
class LevelCatalog {
  LevelCatalog._();

  static const List<Constellation> levels = [
    Constellation(
      id: 'ursa_major',
      name: 'Ursa Major',
      mythStory:
          'Ancient sailors called these seven bright stars the Great Bear.',
      stars: [
        StarPoint(id: 'a', x: 0.2, y: 0.35),
        StarPoint(id: 'b', x: 0.32, y: 0.28),
        StarPoint(id: 'c', x: 0.45, y: 0.32),
        StarPoint(id: 'd', x: 0.58, y: 0.25),
        StarPoint(id: 'e', x: 0.7, y: 0.38),
        StarPoint(id: 'f', x: 0.55, y: 0.52),
        StarPoint(id: 'g', x: 0.38, y: 0.48),
      ],
      correctSequence: ['a', 'b', 'c', 'd', 'e', 'f', 'g'],
      artworkAssetPath: 'assets/constellations/ursa_major.png',
    ),
    Constellation(
      id: 'leo',
      name: 'Leo',
      mythStory: 'The cosmic lion guarded the gates of the summer sky.',
      stars: [
        StarPoint(id: 'a', x: 0.25, y: 0.4),
        StarPoint(id: 'b', x: 0.4, y: 0.3),
        StarPoint(id: 'c', x: 0.55, y: 0.35),
        StarPoint(id: 'd', x: 0.65, y: 0.5),
        StarPoint(id: 'e', x: 0.5, y: 0.6),
      ],
      correctSequence: ['a', 'b', 'c', 'd', 'e'],
    ),
  ];

  static Constellation? byId(String id) {
    for (final level in levels) {
      if (level.id == id) return level;
    }
    return null;
  }
}
