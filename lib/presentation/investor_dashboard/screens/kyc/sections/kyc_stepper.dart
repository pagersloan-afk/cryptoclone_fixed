import 'package:flutter/material.dart';

class KycStepper extends StatelessWidget {
  final int currentStep;

  const KycStepper({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final steps = ["Identity", "Address", "Liveness", "Review"];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(steps.length, (index) {
        final isActive = index == currentStep;
        final isCompleted = index < currentStep;

        return Column(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: isCompleted
                  ? Colors.greenAccent
                  : isActive
                  ? Colors.tealAccent
                  : Colors.white12,
              child: Text(
                "${index + 1}",
                style: TextStyle(
                  color: isCompleted || isActive
                      ? Colors.black
                      : Colors.white70,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              steps[index],
              style: TextStyle(
                color: isActive ? Colors.tealAccent : Colors.white70,
                fontSize: 12,
              ),
            ),
          ],
        );
      }),
    );
  }
}
