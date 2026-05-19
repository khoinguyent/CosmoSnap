import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/app_theme.dart';
import '../models/constellation.dart';
import '../providers/game_state_provider.dart';
import 'widgets/star_canvas_painter.dart';

class GameCanvasScreen extends ConsumerStatefulWidget {
  const GameCanvasScreen({super.key});

  @override
  ConsumerState<GameCanvasScreen> createState() => _GameCanvasScreenState();
}

class _GameCanvasScreenState extends ConsumerState<GameCanvasScreen> {
  static const double _hitRadius = 25;

  String? _hitTestStar(Offset localPosition, Size size, Constellation constellation) {
    for (final star in constellation.stars) {
      final center = Offset(star.x * size.width, star.y * size.height);
      if ((center - localPosition).distance <= _hitRadius) {
        return star.id;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final game = ref.watch(gameStateProvider);
    final notifier = ref.read(gameStateProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(game.constellation.name),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);

          return GestureDetector(
            onPanStart: (details) {
              final starId = _hitTestStar(
                details.localPosition,
                size,
                game.constellation,
              );
              if (starId != null) {
                notifier.beginDrag(starId, details.localPosition);
              }
            },
            onPanUpdate: (details) {
              notifier.updateDrag(details.localPosition);
            },
            onPanEnd: (details) {
              final starId = _hitTestStar(
                details.localPosition,
                size,
                game.constellation,
              );
              if (starId != null) {
                notifier.endDragOnStar(starId);
              } else {
                notifier.cancelDrag();
              }
            },
            child: Stack(
              children: [
                CustomPaint(
                  size: size,
                  painter: StarCanvasPainter(
                    constellation: game.constellation,
                    connections: game.connections,
                    connectedSequence: game.connectedSequence,
                    isSolved: game.isSolved,
                    activeDragFromId: game.activeDragFromId,
                    activeDragPosition: game.activeDragPosition,
                    hitRadius: _hitRadius,
                  ),
                ),
                if (game.isSolved)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      margin: const EdgeInsets.all(24),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.spaceBlack.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppTheme.hudCyan),
                      ),
                      child: Text(
                        game.constellation.mythStory,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
