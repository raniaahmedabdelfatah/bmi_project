import 'package:flutter/material.dart';
class ResultPage extends StatelessWidget {
  final double bmi;
  final String resultText;

  const ResultPage({super.key, required this.bmi, required this.resultText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Calculator"),
        backgroundColor: const Color(0xFF0A0E21),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Your Result",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(
              resultText.toUpperCase(),
              style: TextStyle(
                color: bmi < 18.5
                    ? Colors.yellow
                    : (bmi < 25 ? Colors.green : Colors.red),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(bmi.toStringAsFixed(1),
                style:
                const TextStyle(fontSize: 80, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(
              getInterpretation(),
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 60,
                color: Colors.pink,
                child: const Center(
                  child: Text(
                    "Re-Calculate",
                    style: TextStyle(
                        fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  String getInterpretation() {
    if (bmi < 18.5) {
      return "You are underweight. Try to eat more balanced food.";
    } else if (bmi < 25) {
      return "You have a normal body weight. Good job!";
    } else if (bmi < 30) {
      return "You are overweight (Class I Obesity). Exercise recommended.";
    } else if (bmi < 40) {
      return "You are in Class II Obesity. Consult your doctor.";
    } else {
      return "You are in Class III Obesity. Seek medical advice.";
    }
  }
}