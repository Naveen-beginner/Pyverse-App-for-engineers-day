import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P13 extends StatelessWidget {
  P13({super.key});

final List<Map<String, dynamic>> p13 = [
    {
      "quest": "Write a Python program to find the LCM and GCD of two numbers.",
      "instruct": [
        "Take two integer inputs from the user.",
        "Use the math module for gcd().",
        "Find LCM using the formula: (a × b) / gcd(a, b).",
        "Display both LCM and GCD.",
      ],
      "example": [
        "Input: 12, 18 → Output: GCD = 6, LCM = 36",
        "Input: 4, 5 → Output: GCD = 1, LCM = 20",
      ],
      "code": """import math
a = int(input("Enter first number: "))
b = int(input("Enter second number: "))

g = math.gcd(a, b)
l = (a * b) // g

print("GCD:", g)
print("LCM:", l)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p13);
  }
}
