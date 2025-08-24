import 'package:flutter/material.dart';
import 'package:flip/utils/models/gesture.dart';
import 'package:flip/utils/widgets/taps/gesture_tutorial.dart';

class GestureTutorialOverlay extends StatefulWidget {
  final List<GestureTutorial> tutorials;
  final int currentStep;
  final VoidCallback onSkip;
  final Function(int)? onStepChanged;

  const GestureTutorialOverlay({
    super.key,
    required this.tutorials,
    required this.currentStep,
    required this.onSkip,
    this.onStepChanged,
  });

  @override
  State<GestureTutorialOverlay> createState() => _GestureTutorialOverlayState();
}

class _GestureTutorialOverlayState extends State<GestureTutorialOverlay> {
  late int _currentStep;

  @override
  void initState() {
    super.initState();
    _currentStep = widget.currentStep;
  }

  @override
  void didUpdateWidget(covariant GestureTutorialOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentStep != oldWidget.currentStep) {
      _currentStep = widget.currentStep;
    }
  }

  void _handleNext() {
    final nextStep = _currentStep + 1;
    if (nextStep < widget.tutorials.length) {
      setState(() {
        _currentStep = nextStep;
      });
      // Notify parent if callback provided
      if (widget.onStepChanged != null) {
        widget.onStepChanged!(_currentStep);
      }
    } else {
      // If we've reached the end of tutorials, skip/complete
      widget.onSkip();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withAlpha(200),
        child: Stack(
          children: [
            // Tutorial content
            Center(
              child: GestureTutorialWidget(
                tutorial: widget.tutorials[_currentStep],
                onNext: _handleNext,
              ),
            ),

            // Skip button
            Positioned(
              top: 32,
              right: 16,
              child: TextButton(
                onPressed: widget.onSkip,
                child: Text(
                  'SKIP',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Progress indicators
            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.tutorials.length,
                  (index) => Container(
                    width: 8,
                    height: 8,
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          index == _currentStep
                              ? Theme.of(context).colorScheme.primaryContainer
                              : Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
