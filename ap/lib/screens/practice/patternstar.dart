import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P20 extends StatelessWidget {
  P20({super.key});

final List<Map<String, dynamic>> p20 = [
    {
      "quest": "Write a Python program to print a star pattern (triangle).",
      "instruct": [
        "Take the number of rows as input from the user.",
        "Use nested loops to print stars in a triangular form.",
        "Each row should have one more star than the previous row.",
      ],
      "example": ["Input: 4 → Output:\n*\n**\n***\n****"],
      "code": """rows = int(input("Enter number of rows: "))
for i in range(1, rows + 1):
    print("*" * i)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p20);
  }
}
