import 'dart:math';
import 'package:flutter/material.dart';
import '../../../study/domain/models/study_models.dart';

class FlashcardWidget extends StatefulWidget {
  const FlashcardWidget({
    super.key,
    required this.discoveryItem,
  });

  final DiscoveryItem discoveryItem;

  @override
  State<FlashcardWidget> createState() => _FlashcardWidgetState();
}

class _FlashcardWidgetState extends State<FlashcardWidget> {
  bool _showFront = true;

  void _flip() {
    setState(() {
      _showFront = !_showFront;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _flip,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        transitionBuilder: (Widget child, Animation<double> animation) {
          final rotate = AnimatedBuilder(
            animation: animation,
            child: child,
            builder: (context, child) {
              // Calculate rotation: Front is visible at 0, Back is visible at pi
              // SwitchOut (1 -> 0): 0 -> pi/2 (front) or pi -> pi/2 (back)
              // SwitchIn (0 -> 1): pi/2 -> 0 (front) or pi/2 -> pi (back)
              final angle = (1 - animation.value) * (pi / 2);
              double rotationValue = angle;
              
              if (child!.key == const ValueKey(false)) {
                rotationValue = pi - angle;
              }

              var tilt = ((animation.value - 0.5).abs() - 0.5) * 0.003;
              
              return Transform(
                transform: Matrix4.rotationY(rotationValue)..setEntry(3, 0, tilt),
                alignment: Alignment.center,
                child: child,
              );
            },
          );
          return rotate;
        },
        layoutBuilder: (widget, list) => Stack(children: [widget!, ...list]),
        child: _showFront ? _buildFront() : _buildBack(),
        switchInCurve: Curves.easeInBack,
        switchOutCurve: Curves.easeInBack.flipped,
      ),
    );
  }

  Widget _buildFront() {
    return Container(
      key: const ValueKey(true),
      width: double.infinity,
      height: 400,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: widget.discoveryItem.color.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: widget.discoveryItem.color.withOpacity(0.2),
          width: 2,
        ),
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.help_outline_rounded,
            size: 48,
            color: widget.discoveryItem.color,
          ),
          const SizedBox(height: 24),
          Text(
            widget.discoveryItem.item.title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF102542),
                ),
          ),
          const SizedBox(height: 40),
          Text(
            'TAP TO REVEAL',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: widget.discoveryItem.color,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildBack() {
    return Transform(
      key: const ValueKey(false),
      alignment: Alignment.center,
      transform: Matrix4.rotationY(pi),
      child: Container(
        width: double.infinity,
        height: 400,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              widget.discoveryItem.color,
              widget.discoveryItem.color.withOpacity(0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: widget.discoveryItem.color.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                widget.discoveryItem.subjectName.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              widget.discoveryItem.item.content,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
