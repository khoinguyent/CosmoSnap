import 'package:flutter/material.dart';

import '../../models/constellation.dart';
import '../../providers/game_state_provider.dart';

/// Renders the star field, player lines, and solved constellation outline.
class StarCanvasPainter extends CustomPainter {
  StarCanvasPainter({
    required this.constellation,
    required this.connections,
    required this.connectedSequence,
    required this.isSolved,
    this.activeDragFromId,
    this.activeDragPosition,
    this.hitRadius = 25,
  });

  final Constellation constellation;
  final List<StarConnection> connections;
  final List<String> connectedSequence;
  final bool isSolved;
  final String? activeDragFromId;
  final Offset? activeDragPosition;
  final double hitRadius;

  @override
  void paint(Canvas canvas, Size size) {
    _paintBackgroundStars(canvas, size);

    final linePaint = Paint()
      ..color = const Color(0xFF4DE1FF).withValues(alpha: 0.85)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (final connection in connections) {
      final from = _offsetForStar(connection.fromId, size);
      final to = _offsetForStar(connection.toId, size);
      if (from != null && to != null) {
        canvas.drawLine(from, to, linePaint);
      }
    }

    if (activeDragFromId != null && activeDragPosition != null) {
      final from = _offsetForStar(activeDragFromId!, size);
      if (from != null) {
        canvas.drawLine(from, activeDragPosition!, linePaint);
      }
    }

    if (isSolved) {
      _paintSolvedOutline(canvas, size);
    }

    for (final star in constellation.stars) {
      final center = Offset(star.x * size.width, star.y * size.height);
      final isNext = _isNextTarget(star.id);
      final glow = Paint()
        ..color = (isNext ? const Color(0xFFFFD166) : Colors.white)
            .withValues(alpha: isNext ? 0.9 : 0.7)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(center, hitRadius * 0.55, glow);
      canvas.drawCircle(
        center,
        hitRadius * 0.35,
        Paint()..color = isNext ? const Color(0xFFFFD166) : Colors.white,
      );
    }
  }

  void _paintBackgroundStars(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.15);
    const seeds = [
      Offset(0.1, 0.12),
      Offset(0.85, 0.18),
      Offset(0.72, 0.72),
      Offset(0.15, 0.8),
      Offset(0.5, 0.15),
      Offset(0.33, 0.88),
    ];
    for (final seed in seeds) {
      canvas.drawCircle(
        Offset(seed.dx * size.width, seed.dy * size.height),
        1.5,
        paint,
      );
    }
  }

  void _paintSolvedOutline(Canvas canvas, Size size) {
    final outline = Paint()
      ..color = const Color(0xFF6B4EFF).withValues(alpha: 0.6)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sequence = constellation.correctSequence;
    for (var i = 0; i < sequence.length - 1; i++) {
      final from = _offsetForStar(sequence[i], size);
      final to = _offsetForStar(sequence[i + 1], size);
      if (from != null && to != null) {
        canvas.drawLine(from, to, outline);
      }
    }
  }

  Offset? _offsetForStar(String id, Size size) {
    for (final star in constellation.stars) {
      if (star.id == id) {
        return Offset(star.x * size.width, star.y * size.height);
      }
    }
    return null;
  }

  bool _isNextTarget(String starId) {
    if (isSolved) return false;
    final expectedIndex = connectedSequence.length;
    final sequence = constellation.correctSequence;
    if (expectedIndex >= sequence.length) return false;
    return sequence[expectedIndex] == starId;
  }

  @override
  bool shouldRepaint(covariant StarCanvasPainter oldDelegate) {
    return oldDelegate.connections != connections ||
        oldDelegate.connectedSequence != connectedSequence ||
        oldDelegate.isSolved != isSolved ||
        oldDelegate.activeDragPosition != activeDragPosition;
  }
}
