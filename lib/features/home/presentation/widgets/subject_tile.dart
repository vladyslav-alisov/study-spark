import 'package:flutter/material.dart';

import '../../../study/domain/models/study_models.dart';

class SubjectTile extends StatelessWidget {
  const SubjectTile({
    super.key,
    required this.subject,
    required this.isSelected,
    required this.onSelected,
    required this.onOpen,
  });

  final SubjectContent subject;
  final bool isSelected;
  final VoidCallback onSelected;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelected,
      borderRadius: BorderRadius.circular(24),
      child: Ink(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? subject.color : const Color(0xFFD6E0E8),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: subject.color.withOpacity(0.14),
              child: Icon(subject.icon, color: subject.color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${subject.formulas.length} formulas - ${subject.facts.length} facts - ${subject.questions.length} quiz questions',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF5F7381),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              onPressed: onOpen,
              style: FilledButton.styleFrom(backgroundColor: subject.color),
              child: const Text('Open'),
            ),
          ],
        ),
      ),
    );
  }
}
