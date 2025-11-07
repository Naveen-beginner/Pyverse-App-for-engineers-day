import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l3 = [
  {
    "question": "Which operator is used for exponentiation in Python?",
    "options": ["^", "**", "//", "%%"],
    "correct": "**",
  },
  {
    "question": "What is the result of: 10 % 3?",
    "options": ["3", "1", "0", "10"],
    "correct": "1",
  },
  {
    "question": "The // operator is used for floor division. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which of the following is the assignment operator in Python?",
    "options": ["=", "==", ":=", "!="],
    "correct": "=",
  },
  {
    "question": "What will be the output of: 5 == 5?",
    "options": ["True", "False", "5", "Error"],
    "correct": "True",
  },
  {
    "question": "Which operator is used for logical AND in Python?",
    "options": ["&&", "and", "&", "AND"],
    "correct": "and",
  },
  {
    "question": "The != operator checks if two values are equal. (True/False)",
    "options": ["True", "False"],
    "correct": "False",
  },
  {
    "question": "What is the output of: 2 ** 3?",
    "options": ["6", "8", "9", "16"],
    "correct": "8",
  },
  {
    "question": "Which operator is used to check membership in Python?",
    "options": ["in", "is", "==", "&"],
    "correct": "in",
  },
  {
    "question": "What will be the output of: 10 // 4?",
    "options": ["2.5", "3", "4", "2"],
    "correct": "2",
  },
  {
    "question": "Which of the following is a comparison operator in Python?",
    "options": ["+", "-", ">", "&"],
    "correct": ">",
  },
  {
    "question":
        "The 'is' operator compares object identity, not values. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
];

class L3 extends StatelessWidget {
  const L3({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l3);
  }
}
