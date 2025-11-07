import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P21 extends StatelessWidget {
  P21({super.key});

final List<Map<String, dynamic>> p21 = [
    {
      "quest": "Write a Python program to print a number pyramid pattern.",
      "instruct": [
        "Take the number of rows as input from the user.",
        "Use nested loops to print numbers in a pyramid shape.",
        "Increase the number in each row accordingly.",
      ],
      "example": ["Input: 5 → Output:\n1\n1 2\n1 2 3\n1 2 3 4\n1 2 3 4 5"],
      "code": """rows = int(input("Enter number of rows: "))
for i in range(1, rows + 1):
    for j in range(1, i + 1):
        print(j, end=" ")
    print()""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p21);
  }
}
