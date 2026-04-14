import 'package:flutter/material.dart';

import '../../../study/domain/models/study_models.dart';
import '../controllers/quiz_controller.dart';
import '../widgets/quiz_option_tile.dart';
import 'quiz_result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.title,
    required this.questions,
    required this.accentColor,
  });

  final String title;
  final List<QuizQuestion> questions;
  final Color accentColor;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final QuizController _controller;

  @override
  void initState() {
    super.initState();
    _controller = QuizController(widget.questions);
  }

  void _handleAnswer(int index) {
    setState(() {
      _controller.answer(index);
    });
  }

  void _goNext() {
    if (_controller.isLastQuestion) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => QuizResultScreen(
            title: widget.title,
            score: _controller.score,
            total: _controller.questions.length,
            accentColor: widget.accentColor,
          ),
        ),
      );
      return;
    }

    setState(_controller.nextQuestion);
  }

  @override
  Widget build(BuildContext context) {
    final question = _controller.currentQuestion;

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (_controller.currentIndex + 1) / _controller.questions.length,
              color: widget.accentColor,
              backgroundColor: widget.accentColor.withOpacity(0.16),
            ),
            const SizedBox(height: 16),
            Text(
              'Question ${_controller.currentIndex + 1} of ${_controller.questions.length}',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: widget.accentColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              question.question,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: question.options.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return QuizOptionTile(
                    label: question.options[index],
                    onTap: () => _handleAnswer(index),
                    isSelected: _controller.selectedOption == index,
                    isCorrect: question.correctIndex == index,
                    answered: _controller.answered,
                    accentColor: widget.accentColor,
                  );
                },
              ),
            ),
            if (_controller.answered) ...[
              Text(
                _controller.selectedOption == question.correctIndex
                    ? 'Correct!'
                    : 'Correct answer: ${question.options[question.correctIndex]}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: _controller.selectedOption == question.correctIndex
                      ? Colors.green.shade700
                      : Colors.orange.shade800,
                ),
              ),
              const SizedBox(height: 12),
            ],
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _controller.canAdvance ? _goNext : null,
                style: FilledButton.styleFrom(
                  backgroundColor: widget.accentColor,
                ),
                child: Text(
                  _controller.isLastQuestion ? 'Finish Quiz' : 'Next Question',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
