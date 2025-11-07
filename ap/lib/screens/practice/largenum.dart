import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P10 extends StatelessWidget {
  P10({super.key});

final List<Map<String, dynamic>> p10 = [
    {
      "quest":
          "Write a Python program to find the largest number among three numbers.",
      "instruct": [
        "Take three integer inputs from the user.",
        "Compare the numbers using if-else conditions.",
        "Print the largest number.",
      ],
      "example": [
        "Input: 10, 25, 8 → Output: 25",
        "Input: 15, 15, 12 → Output: 15",
      ],
      "code": """a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
c = int(input("Enter third number: "))

if a >= b and a >= c:
    print("Largest:", a)
elif b >= a and b >= c:
    print("Largest:", b)
else:
    print("Largest:", c)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p10);
  }
}
