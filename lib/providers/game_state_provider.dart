import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/level_catalog.dart';
import '../models/constellation.dart';
import 'profile_provider.dart';

/// A line segment the player drew between two star ids.
class StarConnection {
  const StarConnection({required this.fromId, required this.toId});

  final String fromId;
  final String toId;
}

class GameState {
  const GameState({
    required this.constellation,
    this.connectedSequence = const [],
    this.connections = const [],
    this.isSolved = false,
    this.activeDragFromId,
    this.activeDragPosition,
  });

  final Constellation constellation;
  final List<String> connectedSequence;
  final List<StarConnection> connections;
  final bool isSolved;
  final String? activeDragFromId;
  final Offset? activeDragPosition;

  GameState copyWith({
    Constellation? constellation,
    List<String>? connectedSequence,
    List<StarConnection>? connections,
    bool? isSolved,
    String? activeDragFromId,
    Offset? activeDragPosition,
    bool clearDrag = false,
  }) {
    return GameState(
      constellation: constellation ?? this.constellation,
      connectedSequence: connectedSequence ?? this.connectedSequence,
      connections: connections ?? this.connections,
      isSolved: isSolved ?? this.isSolved,
      activeDragFromId:
          clearDrag ? null : (activeDragFromId ?? this.activeDragFromId),
      activeDragPosition:
          clearDrag ? null : (activeDragPosition ?? this.activeDragPosition),
    );
  }
}

final gameStateProvider =
    StateNotifierProvider<GameStateNotifier, GameState>((ref) {
  return GameStateNotifier(ref);
});

class GameStateNotifier extends StateNotifier<GameState> {
  GameStateNotifier(this._ref)
      : super(GameState(constellation: LevelCatalog.levels.first));

  final Ref _ref;
  static const int pointsPerSolve = 50;

  void selectLevel(Constellation constellation) {
    state = GameState(constellation: constellation);
  }

  void beginDrag(String starId, Offset position) {
    if (state.isSolved) return;
    state = state.copyWith(
      activeDragFromId: starId,
      activeDragPosition: position,
    );
  }

  void updateDrag(Offset position) {
    if (state.activeDragFromId == null) return;
    state = state.copyWith(activeDragPosition: position);
  }

  void endDragOnStar(String targetStarId) {
    final fromId = state.activeDragFromId;
    if (fromId == null || state.isSolved) {
      state = state.copyWith(clearDrag: true);
      return;
    }

    if (fromId == targetStarId) {
      state = state.copyWith(clearDrag: true);
      return;
    }

    if (!_isValidConnection(fromId, targetStarId)) {
      state = state.copyWith(clearDrag: true);
      return;
    }

    final newSequence = state.connectedSequence.isEmpty
        ? [fromId, targetStarId]
        : [...state.connectedSequence, targetStarId];
    final newConnections = [
      ...state.connections,
      StarConnection(fromId: fromId, toId: targetStarId),
    ];

    final solved = _isSequenceComplete(newSequence);
    state = state.copyWith(
      connectedSequence: newSequence,
      connections: newConnections,
      isSolved: solved,
      clearDrag: true,
    );

    if (solved) {
      _ref.read(userProfileProvider.notifier).addStarPoints(pointsPerSolve);
      _ref
          .read(userProfileProvider.notifier)
          .markLevelComplete(state.constellation.id);
    }
  }

  void cancelDrag() {
    state = state.copyWith(clearDrag: true);
  }

  bool _isValidConnection(String fromId, String toId) {
    final expected = state.constellation.correctSequence;
    if (expected.length < 2) return false;

    if (state.connectedSequence.isEmpty) {
      return fromId == expected.first && toId == expected[1];
    }

    final progress = state.connectedSequence;
    if (progress.last != fromId) return false;

    final nextIndex = progress.length;
    if (nextIndex >= expected.length) return false;
    return toId == expected[nextIndex];
  }

  bool _isSequenceComplete(List<String> sequence) {
    final expected = state.constellation.correctSequence;
    if (sequence.length != expected.length) return false;
    for (var i = 0; i < expected.length; i++) {
      if (sequence[i] != expected[i]) return false;
    }
    return true;
  }
}
