import 'package:flutter/material.dart';

import '../domain/models/study_models.dart';
import 'study_repository.dart';

class InMemoryStudyRepository implements StudyRepository {
  const InMemoryStudyRepository();

  @override
  List<SubjectContent> getSubjects() => _subjects;

  @override
  List<QuizQuestion> getMixedQuizQuestions() => _mixedQuestions;

  @override
  List<DiscoveryItem> getDiscoveryItems() {
    final allItems = <DiscoveryItem>[];
    for (final subject in _subjects) {
      for (final formula in subject.formulas) {
        allItems.add(
          DiscoveryItem(
            item: formula,
            subjectName: subject.name,
            color: subject.color,
          ),
        );
      }
      for (final fact in subject.facts) {
        allItems.add(
          DiscoveryItem(
            item: fact,
            subjectName: subject.name,
            color: subject.color,
          ),
        );
      }
    }
    return allItems..shuffle();
  }
}

const _subjects = <SubjectContent>[
  SubjectContent(
    id: SubjectId.math,
    name: 'Math',
    icon: Icons.calculate_outlined,
    color: Color(0xFF1C7C54),
    formulas: [
      StudyItem(title: 'Area of a rectangle', content: 'A = l x w'),
      StudyItem(title: 'Area of a triangle', content: 'A = 1/2 x b x h'),
      StudyItem(title: 'Slope formula', content: 'm = (y2 - y1) / (x2 - x1)'),
    ],
    facts: [
      StudyItem(title: 'Pi', content: 'Pi is approximately 3.14.'),
      StudyItem(
        title: 'Angles in a triangle',
        content: 'The sum of interior angles is 180 degrees.',
      ),
      StudyItem(
        title: 'Negative times negative',
        content: 'A negative number times a negative number is positive.',
      ),
    ],
    questions: [
      QuizQuestion(
        question: 'What is the area formula for a rectangle?',
        options: ['A = l x w', 'A = 2l + 2w', 'A = b x h / 3', 'A = r^2'],
        correctIndex: 0,
      ),
      QuizQuestion(
        question: 'How many degrees are in a triangle?',
        options: ['90', '180', '270', '360'],
        correctIndex: 1,
      ),
      QuizQuestion(
        question: 'What is 6 x 7?',
        options: ['36', '40', '42', '48'],
        correctIndex: 2,
      ),
      QuizQuestion(
        question: 'What is pi approximately?',
        options: ['2.14', '3.14', '4.13', '5.31'],
        correctIndex: 1,
      ),
      QuizQuestion(
        question: 'A negative times a negative is:',
        options: ['negative', 'zero', 'positive', 'undefined'],
        correctIndex: 2,
      ),
    ],
  ),
  SubjectContent(
    id: SubjectId.physics,
    name: 'Physics',
    icon: Icons.rocket_launch_outlined,
    color: Color(0xFF2C6EBA),
    formulas: [
      StudyItem(title: 'Speed', content: 'v = d / t'),
      StudyItem(title: 'Force', content: 'F = m x a'),
      StudyItem(title: 'Weight', content: 'W = m x g'),
    ],
    facts: [
      StudyItem(
        title: 'Gravity on Earth',
        content: 'Earth gravity is about 9.8 m/s^2.',
      ),
      StudyItem(
        title: 'Energy',
        content: 'Energy cannot be created or destroyed.',
      ),
      StudyItem(
        title: 'Light',
        content: 'Light travels faster than sound.',
      ),
    ],
    questions: [
      QuizQuestion(
        question: 'Which formula is used for force?',
        options: ['F = m x a', 'F = d / t', 'F = m / v', 'F = g / t'],
        correctIndex: 0,
      ),
      QuizQuestion(
        question: 'What does v = d / t calculate?',
        options: ['mass', 'speed', 'force', 'energy'],
        correctIndex: 1,
      ),
      QuizQuestion(
        question: 'What is Earth gravity close to?',
        options: ['4.9 m/s^2', '8.1 m/s^2', '9.8 m/s^2', '12.0 m/s^2'],
        correctIndex: 2,
      ),
      QuizQuestion(
        question: 'Which travels faster?',
        options: ['sound', 'light', 'wind', 'a car'],
        correctIndex: 1,
      ),
      QuizQuestion(
        question: 'Weight is calculated with:',
        options: ['W = m x g', 'W = a / t', 'W = v x t', 'W = d - t'],
        correctIndex: 0,
      ),
    ],
  ),
  SubjectContent(
    id: SubjectId.chemistry,
    name: 'Chemistry',
    icon: Icons.science_outlined,
    color: Color(0xFFC26D1D),
    formulas: [
      StudyItem(title: 'Density', content: 'Density = mass / volume'),
      StudyItem(
        title: 'pH scale',
        content: 'pH < 7 acid, pH = 7 neutral, pH > 7 base',
      ),
      StudyItem(title: 'Water formula', content: 'H2O'),
    ],
    facts: [
      StudyItem(
        title: 'Atomic number',
        content: 'Atomic number tells the number of protons.',
      ),
      StudyItem(
        title: 'Periodic table',
        content: 'Elements are arranged by atomic number.',
      ),
      StudyItem(
        title: 'States of matter',
        content: 'Common states are solid, liquid, and gas.',
      ),
    ],
    questions: [
      QuizQuestion(
        question: 'What is the formula for water?',
        options: ['CO2', 'O2', 'H2O', 'NaCl'],
        correctIndex: 2,
      ),
      QuizQuestion(
        question: 'What does atomic number show?',
        options: ['electrons only', 'protons', 'neutrons only', 'mass'],
        correctIndex: 1,
      ),
      QuizQuestion(
        question: 'A pH of 7 is:',
        options: ['acidic', 'neutral', 'basic', 'metallic'],
        correctIndex: 1,
      ),
      QuizQuestion(
        question: 'Density equals:',
        options: ['volume / mass', 'mass / volume', 'mass x heat', 'weight / time'],
        correctIndex: 1,
      ),
      QuizQuestion(
        question: 'Which is a common state of matter?',
        options: ['plasma only', 'solid', 'mineral', 'atom'],
        correctIndex: 1,
      ),
    ],
  ),
];

const _mixedQuestions = <QuizQuestion>[
  QuizQuestion(
    question: 'Which subject uses the formula F = m x a?',
    options: ['Math', 'Physics', 'Chemistry', 'Biology'],
    correctIndex: 1,
  ),
  QuizQuestion(
    question: 'What is the formula for water?',
    options: ['H2O', 'CO2', 'NaOH', 'O3'],
    correctIndex: 0,
  ),
  QuizQuestion(
    question: 'What is the sum of angles in a triangle?',
    options: ['90', '180', '240', '360'],
    correctIndex: 1,
  ),
  QuizQuestion(
    question: 'Light is faster than:',
    options: ['gravity', 'mass', 'sound', 'heat'],
    correctIndex: 2,
  ),
  QuizQuestion(
    question: 'A pH lower than 7 is:',
    options: ['neutral', 'basic', 'acidic', 'frozen'],
    correctIndex: 2,
  ),
];
