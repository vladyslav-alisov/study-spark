import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/home/presentation/screens/home_screen.dart';
import 'features/study/data/study_repository.dart';

class StudySparkApp extends StatelessWidget {
  const StudySparkApp({
    super.key,
    required this.repository,
  });

  final StudyRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Spark',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: HomeScreen(repository: repository),
    );
  }
}
