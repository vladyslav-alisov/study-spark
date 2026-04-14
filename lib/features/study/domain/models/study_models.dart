import 'package:flutter/material.dart';

enum SubjectId {
  math,
  physics,
  chemistry,
}

@immutable
class StudyItem {
  const StudyItem({
    required this.title,
    required this.content,
  });

  final String title;
  final String content;
}

@immutable
class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
}

@immutable
class SubjectContent {
  const SubjectContent({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.formulas,
    required this.facts,
    required this.questions,
  });

  final SubjectId id;
  final String name;
  final IconData icon;
  final Color color;
  final List<StudyItem> formulas;
  final List<StudyItem> facts;
  final List<QuizQuestion> questions;
}
@immutable
class DiscoveryItem {
  const DiscoveryItem({
    required this.item,
    required this.subjectName,
    required this.color,
  });

  final StudyItem item;
  final String subjectName;
  final Color color;
}
