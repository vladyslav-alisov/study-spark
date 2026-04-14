import 'package:flutter/material.dart';

import 'app.dart';
import 'features/study/data/in_memory_study_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  const repository = InMemoryStudyRepository();
  runApp(StudySparkApp(repository: repository));
}
