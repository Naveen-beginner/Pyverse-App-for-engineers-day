import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P17 extends StatelessWidget {
  P17({super.key});

final List<Map<String, dynamic>> p17 = [
    {
      "quest": "Write a Python program to calculate the power of a number.",
      "instruct": [
        "Take base and exponent as input from the user.",
        "Use the ** operator to calculate power.",
        "Print the result.",
      ],
      "example": ["Input: Base = 2, Exponent = 3 → Output: 8"],
      "code": """base = int(input("Enter base: "))
exp = int(input("Enter exponent: "))
print(base ** exp)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p17);
  }
}
