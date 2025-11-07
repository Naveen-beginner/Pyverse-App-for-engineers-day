import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P5 extends StatelessWidget {
  P5({super.key});

final List<Map<String, dynamic>> p5 = [
    {
      "quest":
          "Write a Python program to check whether a string is a palindrome.",
      "instruct": [
        "Take a string input from the user.",
        "Reverse the string using slicing.",
        "Compare the original string with the reversed string.",
        "If both are the same, it is a palindrome.",
      ],
      "example": [
        "Input: madam → Output: Palindrome",
        "Input: hello → Output: Not a Palindrome",
      ],
      "code": """text = input("Enter a string: ")
if text == text[::-1]:
    print("Palindrome")
else:
    print("Not a Palindrome")""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p5);
  }
}
