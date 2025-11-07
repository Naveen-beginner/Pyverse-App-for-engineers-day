import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P19 extends StatelessWidget {
  P19({super.key});

final List<Map<String, dynamic>> p19 = [
    {
      "quest":
          "Write a Python program to check whether a number is a Perfect Number.",
      "instruct": [
        "Take an integer input from the user.",
        "Find all divisors of the number excluding itself.",
        "Sum the divisors.",
        "If the sum equals the original number → it is a Perfect Number.",
      ],
      "example": [
        "Input: 28 → Output: Perfect Number",
        "Input: 12 → Output: Not a Perfect Number",
      ],
      "code": """num = int(input("Enter a number: "))
sum_div = 0
for i in range(1, num):
    if num % i == 0:
        sum_div += i
if sum_div == num:
    print("Perfect Number")
else:
    print("Not a Perfect Number")""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p19);
  }
}
