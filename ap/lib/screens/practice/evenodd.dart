import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P1 extends StatelessWidget {
  P1({super.key});

  final List<Map<String, dynamic>> p1 = [
    {
      "quest":
          "Write a Python program that takes an integer input from the user and checks whether the number is even or odd.",
      "instruct": [
        "Enter any integer number as input.",
        "The program will check if the number is divisible by 2.",
        "If yes → the number is Even. If no → the number is Odd.",
        "The result will be displayed on the screen.",
      ],
      "example": ["Input: 10 → Output: Even", "Input: 7 → Output: Odd"],
      "code":
          """num = int(input("Enter a number: "))\nif num % 2 == 0:\n    print("Even")\nelse:\n    print("Odd")""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p1);
  }
}
