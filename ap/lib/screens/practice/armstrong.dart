import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P6 extends StatelessWidget {
  P6({super.key});

final List<Map<String, dynamic>> p6 = [
    {
      "quest":
          "Write a Python program to check whether a given number is an Armstrong number.",
      "instruct": [
        "Take an integer input from the user.",
        "Count the number of digits in the number.",
        "For each digit, raise it to the power equal to the number of digits.",
        "Sum all these powered values.",
        "If the sum equals the original number → it is an Armstrong number, else not.",
      ],
      "example": [
        "Input: 153 → Output: Armstrong Number",
        "Input: 123 → Output: Not an Armstrong Number",
      ],
      "code": """num = int(input("Enter a number: "))
order = len(str(num))
sum_val = 0

temp = num
while temp > 0:
    digit = temp % 10
    sum_val += digit ** order
    temp //= 10

if num == sum_val:
    print("Armstrong Number")
else:
    print("Not an Armstrong Number")""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p6);
  }
}
