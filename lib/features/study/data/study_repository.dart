import '../domain/models/study_models.dart';

abstract class StudyRepository {
  const StudyRepository();

  List<SubjectContent> getSubjects();
  List<QuizQuestion> getMixedQuizQuestions();
  List<DiscoveryItem> getDiscoveryItems();
}
