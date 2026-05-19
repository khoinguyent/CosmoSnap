import 'package:audioplayers/audioplayers.dart';

/// Thin wrapper around UI sound effects.
class SoundController {
  SoundController() : _player = AudioPlayer();

  final AudioPlayer _player;
  bool enabled = true;

  Future<void> playConnect() => _playAsset('assets/audio/star_connect.mp3');

  Future<void> playSuccess() => _playAsset('assets/audio/triumph.mp3');

  Future<void> _playAsset(String path) async {
    if (!enabled) return;
    try {
      await _player.play(AssetSource(path.replaceFirst('assets/', '')));
    } catch (_) {
      // Assets may be added later; fail silently during scaffold phase.
    }
  }

  void dispose() {
    _player.dispose();
  }
}
