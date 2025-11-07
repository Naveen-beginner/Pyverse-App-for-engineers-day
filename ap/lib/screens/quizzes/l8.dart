import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l8 = [
  {
    "question":
        "Which function is used to convert a string into an integer in Python?",
    "options": ["str()", "int()", "float()", "bool()"],
    "correct": "int()",
  },
  {
    "question":
        "Type casting refers to explicitly converting one data type into another. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "What will be the output of: float(5)?",
    "options": ["'5.0'", "5.0", "Error", "5"],
    "correct": "5.0",
  },
  {
    "question": "Which function converts an integer into a string?",
    "options": ["chr()", "ord()", "str()", "int()"],
    "correct": "str()",
  },
  {
    "question":
        "Implicit type conversion in Python is also called type casting. (True/False)",
    "options": ["True", "False"],
    "correct": "False",
  },
  {
    "question": "What will be the type of: x = int(3.8)?",
    "options": ["int", "float", "str", "bool"],
    "correct": "int",
  },
  {
    "question":
        "Which function converts a number or string into a floating-point number?",
    "options": ["float()", "str()", "int()", "eval()"],
    "correct": "float()",
  },
  {
    "question": "What will be the output of: str(123)?",
    "options": ["123", "'123'", "Error", "None"],
    "correct": "'123'",
  },
  {
    "question": "In Python, bool(0) returns False. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which of the following is an example of implicit type conversion?",
    "options": ["int('10')", "float(3)", "3 + 4.5", "str(5)"],
    "correct": "3 + 4.5",
  },
  {
    "question": "What will be the result of: int('10') + float('5.5')?",
    "options": ["15", "15.5", "10.5", "Error"],
    "correct": "15.5",
  },
  {
    "question":
        "In Python, complex() function is used to create complex numbers. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
];

class L8 extends StatelessWidget {
  const L8({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l8);
  }
}
