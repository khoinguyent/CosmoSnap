import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/level_catalog.dart';
import '../core/theme/app_theme.dart';
import '../providers/game_state_provider.dart';
import '../providers/profile_provider.dart';
import 'game_canvas_screen.dart';
import 'profile_setup_screen.dart';
import 'quiz_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'CosmoSnap',
                style: GoogleFonts.orbitron(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.starGold,
                ),
              ),
              Text(
                'The Lost Constellation',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.hudCyan,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                '${profile.displayName} · ${profile.starPoints} Star Points',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const Spacer(),
              _MenuButton(
                label: 'Star Map',
                icon: Icons.hub_outlined,
                onPressed: () {
                  ref.read(gameStateProvider.notifier).selectLevel(
                        LevelCatalog.levels.first,
                      );
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const GameCanvasScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _MenuButton(
                label: 'Mystery Sky Quiz',
                icon: Icons.quiz_outlined,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const QuizScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _MenuButton(
                label: 'Cadet Profile',
                icon: Icons.person_outline,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ProfileSetupScreen(),
                    ),
                  );
                },
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
    );
  }
}
