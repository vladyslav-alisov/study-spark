import 'package:flutter/material.dart';

import '../../../quiz/presentation/screens/quiz_screen.dart';
import '../../../study/data/study_repository.dart';
import '../../../study/domain/models/study_models.dart';
import '../../../study/presentation/screens/subject_screen.dart';
import '../../../discovery/presentation/screens/discovery_screen.dart';
import '../widgets/home_header_card.dart';
import '../widgets/mixed_quiz_card.dart';
import '../widgets/subject_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.repository});

  final StudyRepository repository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final List<SubjectContent> _subjects;
  late SubjectContent _selectedSubject;

  @override
  void initState() {
    super.initState();
    _subjects = widget.repository.getSubjects();
    _selectedSubject = _subjects.first;
  }

  void _openSubject(SubjectContent subject) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => SubjectScreen(subject: subject)),
    );
  }

  void _openMixedQuiz() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(
          title: 'Mixed Quiz',
          questions: widget.repository.getMixedQuizQuestions(),
          accentColor: const Color(0xFF7A3E9D),
        ),
      ),
    );
  }

  void _openDiscovery() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DiscoveryScreen(repository: widget.repository),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeaderCard(onQuickStart: _openDiscovery),
              const SizedBox(height: 24),
              Text(
                'Choose subject',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              for (final subject in _subjects)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SubjectTile(
                    subject: subject,
                    isSelected: _selectedSubject.id == subject.id,
                    onSelected: () {
                      setState(() {
                        _selectedSubject = subject;
                      });
                    },
                    onOpen: () {
                      setState(() {
                        _selectedSubject = subject;
                      });
                      _openSubject(subject);
                    },
                  ),
                ),
              const SizedBox(height: 8),
              MixedQuizCard(onStart: _openMixedQuiz),
            ],
          ),
        ),
      ),
    );
  }
}
