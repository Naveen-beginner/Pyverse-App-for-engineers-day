import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P4 extends StatelessWidget {
  P4({super.key});

final List<Map<String, dynamic>> p4 = [
    {
      "quest":
          "Write a Python program to display the Fibonacci sequence up to n terms.",
      "instruct": [
        "Take the number of terms as input from the user.",
        "Initialize the first two terms as 0 and 1.",
        "Use a loop to generate the next terms by adding the previous two.",
        "Print the sequence.",
      ],
      "example": [
        "Input: 5 → Output: 0 1 1 2 3",
        "Input: 7 → Output: 0 1 1 2 3 5 8",
      ],
      "code": """n = int(input("Enter number of terms: "))
a, b = 0, 1
for _ in range(n):
    print(a, end=" ")
    a, b = b, a + b""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p4);
  }
}
