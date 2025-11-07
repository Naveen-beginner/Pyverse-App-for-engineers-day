import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P2 extends StatelessWidget {
  P2({super.key});

final List<Map<String, dynamic>> p2 = [
    {
      "quest": "Write a Python program to check whether a number is Prime.",
      "instruct": [
        "Take an integer input from the user.",
        "Check if the number is greater than 1.",
        "Use a loop to check divisibility from 2 to n-1.",
        "If divisible, it’s not prime. Otherwise, it is prime.",
      ],
      "example": ["Input: 7 → Output: Prime", "Input: 10 → Output: Not Prime"],
      "code": """num = int(input("Enter a number: "))
if num > 1:
    for i in range(2, num):
        if num % i == 0:
            print("Not Prime")
            break
    else:
        print("Prime")
else:
    print("Not Prime")""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p2);
  }
}
