import 'package:flutter/material.dart';

import '../../../quiz/presentation/screens/quiz_screen.dart';
import '../../domain/models/study_models.dart';
import '../widgets/study_info_card.dart';
import '../widgets/study_section_header.dart';
import '../widgets/subject_quiz_card.dart';

class SubjectScreen extends StatelessWidget {
  const SubjectScreen({
    super.key,
    required this.subject,
  });

  final SubjectContent subject;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(subject.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StudySectionHeader(
              title: '${subject.name} formulas',
              subtitle: 'Short cards for fast revision',
            ),
            const SizedBox(height: 12),
            for (final formula in subject.formulas)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: StudyInfoCard(
                  title: formula.title,
                  body: formula.content,
                  color: subject.color,
                  icon: Icons.functions_rounded,
                ),
              ),
            const SizedBox(height: 20),
            StudySectionHeader(
              title: '${subject.name} facts',
              subtitle: 'Tiny reminders worth memorizing',
            ),
            const SizedBox(height: 12),
            for (final fact in subject.facts)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: StudyInfoCard(
                  title: fact.title,
                  body: fact.content,
                  color: subject.color,
                  icon: Icons.lightbulb_outline_rounded,
                ),
              ),
            const SizedBox(height: 20),
            SubjectQuizCard(
              subjectName: subject.name,
              accentColor: subject.color,
              onStart: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => QuizScreen(
                      title: '${subject.name} Quiz',
                      questions: subject.questions,
                      accentColor: subject.color,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
