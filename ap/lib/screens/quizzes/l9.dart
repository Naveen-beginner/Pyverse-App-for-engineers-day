import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l9 = [
  {
    "question": "Which keyword is used to handle exceptions in Python?",
    "options": ["catch", "try", "except", "error"],
    "correct": "except",
  },
  {
    "question":
        "The 'finally' block in Python always executes, whether an error occurs or not. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which of the following will raise a ZeroDivisionError?",
    "options": ["10 / 0", "10 // 2", "10 * 0", "10 + 0"],
    "correct": "10 / 0",
  },
  {
    "question": "What is the correct syntax for a try-except block?",
    "options": [
      "try-except",
      "try { } except { }",
      "try: ... except:",
      "catch: ... except:",
    ],
    "correct": "try: ... except:",
  },
  {
    "question":
        "In Python, 'raise' is used to throw an exception. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which built-in exception is raised when you try to access an undefined variable?",
    "options": ["NameError", "TypeError", "ValueError", "IndexError"],
    "correct": "NameError",
  },
  {
    "question":
        "Which block can be used after try-except to execute code regardless of exceptions?",
    "options": ["always", "finally", "last", "end"],
    "correct": "finally",
  },
  {
    "question":
        "The 'else' block in exception handling runs only if no error occurs. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which error occurs if you try to open a non-existing file in read mode?",
    "options": ["FileNotFoundError", "IOError", "TypeError", "OSError"],
    "correct": "FileNotFoundError",
  },
  {
    "question": "What will be the output of: int('abc')?",
    "options": ["123", "Error", "ValueError", "TypeError"],
    "correct": "ValueError",
  },
  {
    "question": "Which of the following is NOT an exception type in Python?",
    "options": ["KeyError", "SyntaxError", "LogicError", "IndexError"],
    "correct": "LogicError",
  },
  {
    "question":
        "You can handle multiple exceptions in a single try block. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
];

class L9 extends StatelessWidget {
  const L9({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l9);
  }
}
