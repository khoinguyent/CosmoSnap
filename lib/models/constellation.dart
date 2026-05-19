/// A star position on the canvas using relative coordinates (0.0–1.0).
class StarPoint {
  const StarPoint({
    required this.id,
    required this.x,
    required this.y,
  });

  final String id;
  final double x;
  final double y;
}

/// Constellation level definition: stars, solve order, and lore.
class Constellation {
  const Constellation({
    required this.id,
    required this.name,
    required this.stars,
    required this.correctSequence,
    required this.mythStory,
    this.artworkAssetPath,
  });

  final String id;
  final String name;
  final List<StarPoint> stars;
  final List<String> correctSequence;
  final String mythStory;
  final String? artworkAssetPath;
}
