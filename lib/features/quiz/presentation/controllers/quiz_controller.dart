import '../../../study/domain/models/study_models.dart';

class QuizController {
  QuizController(this.questions);

  final List<QuizQuestion> questions;

  int currentIndex = 0;
  int score = 0;
  bool answered = false;
  int? selectedOption;

  QuizQuestion get currentQuestion => questions[currentIndex];

  bool get isLastQuestion => currentIndex == questions.length - 1;

  bool get canAdvance => answered;

  bool answer(int optionIndex) {
    if (answered) {
      return optionIndex == currentQuestion.correctIndex;
    }

    selectedOption = optionIndex;
    answered = true;
    final isCorrect = optionIndex == currentQuestion.correctIndex;
    if (isCorrect) {
      score++;
    }
    return isCorrect;
  }

  void nextQuestion() {
    if (isLastQuestion) {
      return;
    }

    currentIndex++;
    answered = false;
    selectedOption = null;
  }
}
