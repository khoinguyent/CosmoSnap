import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/app_theme.dart';
import '../models/user_profile.dart';
import '../providers/profile_provider.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  late final TextEditingController _nameController;
  late CadetSpecies _species;
  late int _skinToneIndex;
  late bool _helmetEnabled;

  static const _skinTones = [
    Color(0xFFF1C27D),
    Color(0xFFE0AC69),
    Color(0xFFC68642),
    Color(0xFF8D5524),
    Color(0xFF90EE90),
    Color(0xFFB0BEC5),
  ];

  @override
  void initState() {
    super.initState();
    final profile = ref.read(userProfileProvider);
    _nameController = TextEditingController(text: profile.displayName);
    _species = profile.species;
    _skinToneIndex = profile.skinToneIndex;
    _helmetEnabled = profile.helmetEnabled;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final profile = UserProfile(
      displayName: _nameController.text.trim().isEmpty
          ? 'Cadet'
          : _nameController.text.trim(),
      species: _species,
      skinToneIndex: _skinToneIndex,
      helmetEnabled: _helmetEnabled,
      starPoints: ref.read(userProfileProvider).starPoints,
      completedLevelIds: ref.read(userProfileProvider).completedLevelIds,
      selectedBadgeId: ref.read(userProfileProvider).selectedBadgeId,
    );
    await ref.read(userProfileProvider.notifier).updateProfile(profile);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadet Profile')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: _skinTones[_skinToneIndex % _skinTones.length],
              child: Icon(
                _helmetEnabled ? Icons.shield_moon : Icons.face,
                size: 40,
                color: AppTheme.spaceBlack,
              ),
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Cadet Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          Text('Species', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<CadetSpecies>(
            segments: const [
              ButtonSegment(value: CadetSpecies.human, label: Text('Human')),
              ButtonSegment(value: CadetSpecies.alien, label: Text('Alien')),
              ButtonSegment(value: CadetSpecies.robot, label: Text('Robot')),
            ],
            selected: {_species},
            onSelectionChanged: (value) {
              setState(() => _species = value.first);
            },
          ),
          const SizedBox(height: 24),
          Text('Skin Tone', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            children: List.generate(_skinTones.length, (index) {
              return GestureDetector(
                onTap: () => setState(() => _skinToneIndex = index),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _skinTones[index],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _skinToneIndex == index
                          ? AppTheme.starGold
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 24),
          SwitchListTile(
            title: const Text('Helmet'),
            value: _helmetEnabled,
            onChanged: (value) => setState(() => _helmetEnabled = value),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _save,
            child: const Text('Save Cadet'),
          ),
        ],
      ),
    );
  }
}
