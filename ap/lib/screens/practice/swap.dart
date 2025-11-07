import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P12 extends StatelessWidget {
  P12({super.key});

final List<Map<String, dynamic>> p12 = [
    {
      "quest": "Write a Python program to swap two numbers.",
      "instruct": [
        "Take two numbers as input from the user.",
        "Use a temporary variable or tuple unpacking to swap.",
        "Print the swapped values.",
      ],
      "example": ["Input: a=5, b=10 → Output: a=10, b=5"],
      "code": """a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
a, b = b, a
print("After Swapping: a =", a, "b =", b)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p12);
  }
}
