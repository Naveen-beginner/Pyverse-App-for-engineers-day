import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P7 extends StatelessWidget {
  P7({super.key});

final List<Map<String, dynamic>> p7 = [
    {
      "quest": "Write a Python program to reverse a string.",
      "instruct": [
        "Take a string input from the user.",
        "Use slicing to reverse the string.",
        "Print the reversed string.",
      ],
      "example": ["Input: hello → Output: olleh"],
      "code": """text = input("Enter a string: ")
print("Reversed String:", text[::-1])""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p7);
  }
}
