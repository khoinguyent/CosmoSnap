import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import '../../models/user_profile.dart';

/// Persists cadet profile in a local Hive box (no backend).
class ProfileRepository {
  static const String boxName = 'user_profile';

  Future<void> init() async {
    if (!Hive.isBoxOpen(boxName)) {
      await Hive.openBox<Map>(boxName);
    }
  }

  Box<Map> get _box => Hive.box<Map>(boxName);

  UserProfile load() {
    final raw = _box.get('profile');
    if (raw == null) return const UserProfile();
    return UserProfile.fromMap(raw);
  }

  Future<void> save(UserProfile profile) async {
    await _box.put('profile', profile.toMap());
  }
}
