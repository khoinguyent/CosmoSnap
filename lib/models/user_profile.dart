/// Local cadet profile persisted in Hive.
class UserProfile {
  const UserProfile({
    this.displayName = 'Cadet',
    this.species = CadetSpecies.human,
    this.skinToneIndex = 0,
    this.helmetEnabled = true,
    this.starPoints = 0,
    this.completedLevelIds = const [],
    this.selectedBadgeId,
  });

  final String displayName;
  final CadetSpecies species;
  final int skinToneIndex;
  final bool helmetEnabled;
  final int starPoints;
  final List<String> completedLevelIds;
  final String? selectedBadgeId;

  UserProfile copyWith({
    String? displayName,
    CadetSpecies? species,
    int? skinToneIndex,
    bool? helmetEnabled,
    int? starPoints,
    List<String>? completedLevelIds,
    String? selectedBadgeId,
  }) {
    return UserProfile(
      displayName: displayName ?? this.displayName,
      species: species ?? this.species,
      skinToneIndex: skinToneIndex ?? this.skinToneIndex,
      helmetEnabled: helmetEnabled ?? this.helmetEnabled,
      starPoints: starPoints ?? this.starPoints,
      completedLevelIds: completedLevelIds ?? this.completedLevelIds,
      selectedBadgeId: selectedBadgeId ?? this.selectedBadgeId,
    );
  }

  Map<String, dynamic> toMap() => {
        'displayName': displayName,
        'species': species.name,
        'skinToneIndex': skinToneIndex,
        'helmetEnabled': helmetEnabled,
        'starPoints': starPoints,
        'completedLevelIds': completedLevelIds,
        'selectedBadgeId': selectedBadgeId,
      };

  factory UserProfile.fromMap(Map<dynamic, dynamic> map) {
    return UserProfile(
      displayName: map['displayName'] as String? ?? 'Cadet',
      species: CadetSpecies.values.firstWhere(
        (s) => s.name == map['species'],
        orElse: () => CadetSpecies.human,
      ),
      skinToneIndex: map['skinToneIndex'] as int? ?? 0,
      helmetEnabled: map['helmetEnabled'] as bool? ?? true,
      starPoints: map['starPoints'] as int? ?? 0,
      completedLevelIds: (map['completedLevelIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      selectedBadgeId: map['selectedBadgeId'] as String?,
    );
  }
}

enum CadetSpecies { human, alien, robot }
