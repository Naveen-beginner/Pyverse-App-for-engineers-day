import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P11 extends StatelessWidget {
  P11({super.key});

final List<Map<String, dynamic>> p11 = [
    {
      "quest": "Write a Python program to find the smallest number in a list.",
      "instruct": [
        "Take a list of numbers.",
        "Use the min() function to find the smallest value.",
        "Print the result.",
      ],
      "example": ["Input: [5,3,8,1,4] → Output: 1"],
      "code": """nums = [5, 3, 8, 1, 4]
print("Smallest number:", min(nums))""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p11);
  }
}
