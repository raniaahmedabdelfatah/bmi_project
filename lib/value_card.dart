import 'package:bmi_project/roundicone_button.dart';
import 'package:flutter/material.dart';
class ValueCard extends StatelessWidget {
  final String label;
  final int value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const ValueCard(
      {super.key,
        required this.label,
        required this.value,
        required this.onIncrement,
        required this.onDecrement});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1D1E33),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontSize: 18)),
          Text(value.toString(),
              style:
              const TextStyle(fontSize: 50, fontWeight: FontWeight.bold)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RoundIconButton(icon: Icons.remove, onPressed: onDecrement),
              const SizedBox(width: 10),
              RoundIconButton(icon: Icons.add, onPressed: onIncrement),
            ],
          )
        ],
      ),
    );
  }
}
