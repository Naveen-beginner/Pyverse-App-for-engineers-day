import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P8 extends StatelessWidget {
  P8({super.key});

final List<Map<String, dynamic>> p8 = [
    {
      "quest": "Write a Python program to reverse a number.",
      "instruct": [
        "Take an integer input from the user.",
        "Initialize a variable to store the reversed number.",
        "Extract digits using modulus and build the reverse.",
        "Print the reversed number.",
      ],
      "example": ["Input: 1234 → Output: 4321"],
      "code": """num = int(input("Enter a number: "))
rev = 0
while num > 0:
    digit = num % 10
    rev = rev * 10 + digit
    num //= 10
print("Reversed Number:", rev)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p8);
  }
}
