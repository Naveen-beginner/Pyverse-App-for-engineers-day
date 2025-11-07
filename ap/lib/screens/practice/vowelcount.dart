import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P15 extends StatelessWidget {
  P15({super.key});

final List<Map<String, dynamic>> p15 = [
    {
      "quest": "Write a Python program to count vowels in a string.",
      "instruct": [
        "Take a string input from the user.",
        "Define vowels as a, e, i, o, u (case-insensitive).",
        "Iterate through the string and count vowels.",
        "Print the count.",
      ],
      "example": ["Input: hello world → Output: 3"],
      "code": """text = input("Enter a string: ")
vowels = "aeiouAEIOU"
count = 0
for ch in text:
    if ch in vowels:
        count += 1
print("Number of vowels:", count)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p15);
  }
}
