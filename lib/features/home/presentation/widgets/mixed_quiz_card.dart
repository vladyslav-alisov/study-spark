import 'package:flutter/material.dart';

class MixedQuizCard extends StatelessWidget {
  const MixedQuizCard({
    super.key,
    required this.onStart,
  });

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mixed Quiz',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Test yourself with 5 quick questions from all three subjects.',
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onStart,
              icon: const Icon(Icons.quiz_outlined),
              label: const Text('Start Mixed Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
