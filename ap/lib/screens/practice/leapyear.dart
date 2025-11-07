import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P14 extends StatelessWidget {
  P14({super.key});

final List<Map<String, dynamic>> p14 = [
    {
      "quest":
          "Write a Python program to check whether a given year is a leap year or not.",
      "instruct": [
        "Take a year as input from the user.",
        "A year is a leap year if it is divisible by 4 but not divisible by 100, OR divisible by 400.",
        "Use if-else statements to check the condition.",
        "Print whether the year is a leap year or not.",
      ],
      "example": [
        "Input: 2020 → Output: Leap Year",
        "Input: 1900 → Output: Not a Leap Year",
      ],
      "code": """year = int(input("Enter a year: "))
if (year % 4 == 0 and year % 100 != 0) or (year % 400 == 0):
    print("Leap Year")
else:
    print("Not a Leap Year")""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p14);
  }
}
