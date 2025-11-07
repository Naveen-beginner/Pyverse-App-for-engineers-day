import 'package:flutter/material.dart';
import '../../widget/practice_logic.dart';

class P22 extends StatelessWidget {
  P22({super.key});

final List<Map<String, dynamic>> p22 = [
    {
      "quest": "Write a Python program to add two matrices.",
      "instruct": [
        "Take two 2D lists (matrices) as input.",
        "Ensure both matrices have the same dimensions.",
        "Use nested loops to add corresponding elements.",
        "Store the result in a new matrix and display it.",
      ],
      "example": [
        "Input: [[1,2],[3,4]], [[5,6],[7,8]] → Output: [[6,8],[10,12]]",
      ],
      "code": """A = [[1, 2], [3, 4]]
B = [[5, 6], [7, 8]]

result = [[0, 0], [0, 0]]

for i in range(len(A)):
    for j in range(len(A[0])):
        result[i][j] = A[i][j] + B[i][j]

print("Resultant Matrix:")
for row in result:
    print(row)""",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PracticeScreen(slider: p22);
  }
}
