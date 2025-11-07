import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l5 = [
  {
    "question": "Which keyword is used to define a function in Python?",
    "options": ["func", "function", "def", "define"],
    "correct": "def",
  },
  {
    "question": "What will be the output of: len('Python')?",
    "options": ["5", "6", "7", "Error"],
    "correct": "6",
  },
  {
    "question":
        "In Python, a function can return multiple values. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "What is the correct syntax to call a function named myFunc?",
    "options": ["call myFunc", "myFunc()", "func myFunc", "run(myFunc)"],
    "correct": "myFunc()",
  },
  {
    "question": "Which keyword is used to return a value from a function?",
    "options": ["break", "return", "exit", "yield"],
    "correct": "return",
  },
  {
    "question":
        "If a function does not have a return statement, it returns None by default. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "What will be the output of: abs(-10)?",
    "options": ["-10", "10", "Error", "None"],
    "correct": "10",
  },
  {
    "question": "Which of the following is a built-in Python function?",
    "options": ["add()", "input()", "create()", "make()"],
    "correct": "input()",
  },
  {
    "question":
        "A function in Python can be defined without parameters. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "What will be the output of: round(4.7)?",
    "options": ["4", "5", "4.7", "Error"],
    "correct": "5",
  },
  {
    "question":
        "Which keyword is used to define an anonymous function in Python?",
    "options": ["lambda", "def", "func", "anon"],
    "correct": "lambda",
  },
  {
    "question": "The print() function in Python returns a value. (True/False)",
    "options": ["True", "False"],
    "correct": "False",
  },
];

class L5 extends StatelessWidget {
  const L5({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l5);
  }
}
