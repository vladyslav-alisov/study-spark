import 'package:flutter/material.dart';

class QuizOptionTile extends StatelessWidget {
  const QuizOptionTile({
    super.key,
    required this.label,
    required this.onTap,
    required this.isSelected,
    required this.isCorrect,
    required this.answered,
    required this.accentColor,
  });

  final String label;
  final VoidCallback onTap;
  final bool isSelected;
  final bool isCorrect;
  final bool answered;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _backgroundColor(),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _borderColor()),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Color _backgroundColor() {
    if (!answered) {
      return Colors.white;
    }
    if (isCorrect) {
      return Colors.green.shade50;
    }
    if (isSelected) {
      return Colors.red.shade50;
    }
    return Colors.white;
  }

  Color _borderColor() {
    if (!answered) {
      return isSelected ? accentColor : const Color(0xFFD6E0E8);
    }
    if (isCorrect) {
      return Colors.green;
    }
    if (isSelected) {
      return Colors.red;
    }
    return const Color(0xFFD6E0E8);
  }
}
