import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l2 = [
  {
    "question": "Which of the following is a valid variable name in Python?",
    "options": ["2value", "value_2", "value-2", "value 2"],
    "correct": "value_2",
  },
  {
    "question": "What is the correct data type of: x = 3.5?",
    "options": ["int", "float", "string", "bool"],
    "correct": "float",
  },
  {
    "question": "Python variable names are case-sensitive. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which function is used to take input from the user?",
    "options": ["get()", "read()", "input()", "scan()"],
    "correct": "input()",
  },
  {
    "question": "Which of the following is a mutable data type in Python?",
    "options": ["tuple", "list", "str", "int"],
    "correct": "list",
  },
  {
    "question": "What will be the output of: type('Hello')?",
    "options": [
      "<class 'str'>",
      "<class 'int'>",
      "<class 'float'>",
      "<class 'bool'>",
    ],
    "correct": "<class 'str'>",
  },
  {
    "question":
        "Can a variable name in Python start with an underscore (_) ? (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which operator is used for string concatenation in Python?",
    "options": ["+", "*", "&", "%"],
    "correct": "+",
  },
  {
    "question": "What is the output of: print(bool(0))?",
    "options": ["True", "False", "0", "Error"],
    "correct": "False",
  },
  {
    "question":
        "Which of the following data types is used to store True/False values?",
    "options": ["str", "bool", "int", "float"],
    "correct": "bool",
  },
  {
    "question": "Which statement is used to display output in Python?",
    "options": ["echo", "display", "print", "write"],
    "correct": "print",
  },
  {
    "question": "What will be the type of variable x if we assign x = '100'?",
    "options": ["int", "float", "str", "bool"],
    "correct": "str",
  },
];

class L2 extends StatelessWidget {
  const L2({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l2);
  }
}
