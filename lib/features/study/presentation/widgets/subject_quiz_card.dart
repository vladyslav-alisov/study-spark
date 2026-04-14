import 'package:flutter/material.dart';

class SubjectQuizCard extends StatelessWidget {
  const SubjectQuizCard({
    super.key,
    required this.subjectName,
    required this.accentColor,
    required this.onStart,
  });

  final String subjectName;
  final Color accentColor;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$subjectName quiz',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Answer 5 one-choice questions and check your score.',
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              onPressed: onStart,
              style: FilledButton.styleFrom(backgroundColor: accentColor),
              child: const Text('Start'),
            ),
          ],
        ),
      ),
    );
  }
}
