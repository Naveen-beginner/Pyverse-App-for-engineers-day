import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P23 extends StatelessWidget {
  P23({super.key});

final List<Map<String, dynamic>> p23 = [
    {
      "quest": "Write a Python program to find the transpose of a matrix.",
      "instruct": [
        "Take a 2D list (matrix).",
        "Use nested loops or list comprehension to swap rows and columns.",
        "Print the transposed matrix.",
      ],
      "example": ["Input: [[1,2],[3,4],[5,6]] → Output: [[1,3,5],[2,4,6]]"],
      "code": """A = [[1, 2], [3, 4], [5, 6]]
transpose = [[row[i] for row in A] for i in range(len(A[0]))]
print("Transpose:")
for row in transpose:
    print(row)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p23);
  }
}
