import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P18 extends StatelessWidget {
  P18({super.key});

final List<Map<String, dynamic>> p18 = [
    {
      "quest":
          "Write a Python program to check whether a number is a Strong Number.",
      "instruct": [
        "Take an integer input from the user.",
        "For each digit, find its factorial.",
        "Sum the factorial values.",
        "If the sum equals the original number → Strong Number.",
      ],
      "example": [
        "Input: 145 → Output: Strong Number",
        "Input: 123 → Output: Not a Strong Number",
      ],
      "code": """import math
num = int(input("Enter a number: "))
sum_val = 0
temp = num
while temp > 0:
    digit = temp % 10
    sum_val += math.factorial(digit)
    temp //= 10
if sum_val == num:
    print("Strong Number")
else:
    print("Not a Strong Number")""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p18);
  }
}
