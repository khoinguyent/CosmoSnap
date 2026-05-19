import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/storage/profile_repository.dart';
import '../models/user_profile.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository();
});

final userProfileProvider =
    StateNotifierProvider<UserProfileNotifier, UserProfile>((ref) {
  return UserProfileNotifier(ref.read(profileRepositoryProvider));
});

class UserProfileNotifier extends StateNotifier<UserProfile> {
  UserProfileNotifier(this._repository) : super(const UserProfile()) {
    state = _repository.load();
  }

  final ProfileRepository _repository;

  Future<void> updateProfile(UserProfile profile) async {
    state = profile;
    await _repository.save(profile);
  }

  Future<void> addStarPoints(int points) async {
    await updateProfile(state.copyWith(starPoints: state.starPoints + points));
  }

  Future<void> markLevelComplete(String levelId) async {
    if (state.completedLevelIds.contains(levelId)) return;
    await updateProfile(
      state.copyWith(
        completedLevelIds: [...state.completedLevelIds, levelId],
      ),
    );
  }
}
