import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P24 extends StatelessWidget {
  P24({super.key});

final List<Map<String, dynamic>> p24 = [
    {
      "quest":
          "Write a Python program to sort a list of numbers in ascending order.",
      "instruct": [
        "Take a list of numbers.",
        "Use the sort() method to sort the list.",
        "Print the sorted list.",
      ],
      "example": ["Input: [3,1,4,2] → Output: [1,2,3,4]"],
      "code": """nums = [3, 1, 4, 2]
nums.sort()
print("Sorted List:", nums)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p24);
  }
}
