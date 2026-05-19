import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/app_theme.dart';
import '../providers/profile_provider.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int _questionIndex = 0;
  String? _feedback;

  static const _questions = [
    _QuizQuestion(
      prompt: 'Which constellation is known as the Great Bear?',
      choices: ['Orion', 'Ursa Major', 'Leo', 'Cygnus'],
      correctIndex: 1,
    ),
    _QuizQuestion(
      prompt: 'How many official constellations are in the sky?',
      choices: ['48', '64', '88', '100'],
      correctIndex: 2,
    ),
  ];

  void _answer(int choiceIndex) {
    final question = _questions[_questionIndex];
    if (choiceIndex == question.correctIndex) {
      setState(() => _feedback = 'Correct! +25 Star Points');
      ref.read(userProfileProvider.notifier).addStarPoints(25);
    } else {
      setState(() => _feedback = 'Not quite — try the next beacon!');
    }
  }

  void _nextQuestion() {
    setState(() {
      _feedback = null;
      if (_questionIndex < _questions.length - 1) {
        _questionIndex++;
      } else {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_questionIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Mystery Sky')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              question.prompt,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),
            for (var i = 0; i < question.choices.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OutlinedButton(
                  onPressed: _feedback == null ? () => _answer(i) : null,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: AppTheme.hudCyan),
                    padding: const EdgeInsets.all(16),
                  ),
                  child: Text(question.choices[i]),
                ),
              ),
            if (_feedback != null) ...[
              const SizedBox(height: 16),
              Text(
                _feedback!,
                style: const TextStyle(color: AppTheme.starGold),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _nextQuestion,
                child: Text(
                  _questionIndex < _questions.length - 1
                      ? 'Next Question'
                      : 'Return to Base',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _QuizQuestion {
  const _QuizQuestion({
    required this.prompt,
    required this.choices,
    required this.correctIndex,
  });

  final String prompt;
  final List<String> choices;
  final int correctIndex;
}
