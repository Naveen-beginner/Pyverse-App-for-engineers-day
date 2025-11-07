import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P9 extends StatelessWidget {
  P9({super.key});

final List<Map<String, dynamic>> p9 = [
    {
      "quest":
          "Write a Python program to find the sum of natural numbers up to n.",
      "instruct": [
        "Take an integer input n from the user.",
        "Use a loop to add numbers from 1 to n.",
        "Print the sum.",
      ],
      "example": ["Input: 5 → Output: 15"],
      "code": """n = int(input("Enter a number: "))
total = 0
for i in range(1, n+1):
    total += i
print("Sum =", total)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p9);
  }
}
