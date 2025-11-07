import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P16 extends StatelessWidget {
  P16({super.key});

final List<Map<String, dynamic>> p16 = [
    {
      "quest": "Write a Python program to find all factors of a given number.",
      "instruct": [
        "Take an integer input from the user.",
        "Check all numbers from 1 to the given number.",
        "If the number divides evenly (remainder 0), it is a factor.",
        "Display all factors.",
      ],
      "example": ["Input: 12 → Output: 1 2 3 4 6 12", "Input: 7 → Output: 1 7"],
      "code": """num = int(input("Enter a number: "))
print("Factors are:")
for i in range(1, num + 1):
    if num % i == 0:
        print(i, end=" ")""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p16);
  }
}
