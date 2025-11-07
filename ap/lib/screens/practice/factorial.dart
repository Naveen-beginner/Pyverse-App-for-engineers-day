import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P3 extends StatelessWidget {
  P3({super.key});

  final List<Map<String, dynamic>> p3 = [
    {
      "quest": "Write a Python program to find the factorial of a number.",
      "instruct": [
        "Take an integer input from the user.",
        "Initialize a variable to store the result (start with 1).",
        "Multiply the result by each number from 1 up to the input number.",
        "Display the final result.",
      ],
      "example": ["Input: 5 → Output: 120", "Input: 3 → Output: 6"],
      "code": """num = int(input("Enter a number: "))
fact = 1
for i in range(1, num + 1):
    fact *= i
print("Factorial:", fact)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p3);
  }
}
