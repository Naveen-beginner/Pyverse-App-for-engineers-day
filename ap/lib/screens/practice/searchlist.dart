import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P25 extends StatelessWidget {
  P25({super.key});

final List<Map<String, dynamic>> p25 = [
    {
      "quest": "Write a Python program to search for an element in a list.",
      "instruct": [
        "Take a list of numbers.",
        "Take the search element as input from the user.",
        "Check if the element exists in the list using 'in'.",
        "Print whether it is found or not.",
      ],
      "example": [
        "Input: [1,2,3,4], Search = 3 → Output: Found",
        "Input: [1,2,3,4], Search = 5 → Output: Not Found",
      ],
      "code": """nums = [1, 2, 3, 4, 5]
x = int(input("Enter element to search: "))
if x in nums:
    print("Found")
else:
    print("Not Found")""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p25);
  }
}
