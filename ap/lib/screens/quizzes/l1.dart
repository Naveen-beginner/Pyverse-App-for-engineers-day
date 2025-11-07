import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l1 = [
  {
    "question": "Who developed the Python programming language?",
    "options": [
      "Guido van Rossum",
      "James Gosling",
      "Dennis Ritchie",
      "Bjarne Stroustrup",
    ],
    "correct": "Guido van Rossum",
  },
  {
    "question": "In which year was Python first released?",
    "options": ["1985", "1991", "2000", "1995"],
    "correct": "1991",
  },
  {
    "question": "Python is an interpreted language. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which symbol is used to write comments in Python?",
    "options": ["//", "#", "/* */", "<!-- -->"],
    "correct": "#",
  },
  {
    "question": "Which file extension is used for Python files?",
    "options": [".java", ".py", ".cpp", ".txt"],
    "correct": ".py",
  },
  {
    "question":
        "Python is case-sensitive when dealing with identifiers. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which function is used to display output in Python?",
    "options": ["print()", "display()", "echo()", "write()"],
    "correct": "print()",
  },
  {
    "question": "What will be the output of: print(2 + 3 * 2)?",
    "options": ["10", "12", "8", "7"],
    "correct": "8",
  },
  {
    "question": "Which keyword is used to define a function in Python?",
    "options": ["func", "function", "def", "define"],
    "correct": "def",
  },
  {
    "question":
        "Python supports both object-oriented and procedural programming. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which of the following is the correct way to take input from the user?",
    "options": ["get()", "scan()", "input()", "read()"],
    "correct": "input()",
  },
  {
    "question": "What is the correct output of: print(type(10))?",
    "options": [
      "<class 'int'>",
      "<class 'float'>",
      "<class 'str'>",
      "<class 'number'>",
    ],
    "correct": "<class 'int'>",
  },
];

class L1 extends StatelessWidget {
  const L1({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l1);
  }
}
