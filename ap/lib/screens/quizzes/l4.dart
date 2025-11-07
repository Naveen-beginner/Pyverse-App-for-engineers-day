import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l4 = [
  {
    "question": "Which keyword is used for decision making in Python?",
    "options": ["if", "loop", "switch", "for"],
    "correct": "if",
  },
  {
    "question": "What will be the output of: if 5 > 3: print('Yes')?",
    "options": ["No output", "Yes", "Error", "5 > 3"],
    "correct": "Yes",
  },
  {
    "question":
        "In Python, 'elif' is used as an alternative to multiple if statements. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which keyword is used to exit a loop immediately?",
    "options": ["stop", "exit", "break", "continue"],
    "correct": "break",
  },
  {
    "question":
        "The 'continue' statement skips the current iteration of a loop. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which loop is used when the number of iterations is not known in advance?",
    "options": ["for loop", "while loop", "switch", "goto"],
    "correct": "while loop",
  },
  {
    "question": "What will be the output of: for i in range(3): print(i)?",
    "options": ["1 2 3", "0 1 2", "0 1 2 3", "Error"],
    "correct": "0 1 2",
  },
  {
    "question":
        "The 'pass' statement in Python is used as a placeholder. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which statement is used to execute a block of code repeatedly?",
    "options": ["if", "loop", "while", "elif"],
    "correct": "while",
  },
  {
    "question":
        "What will be the output of: if 10 == 5: print('A') else: print('B')?",
    "options": ["A", "B", "Error", "10"],
    "correct": "B",
  },
  {
    "question":
        "The 'for' loop in Python can be used to iterate over a list. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which of the following is NOT a control statement in Python?",
    "options": ["break", "continue", "pass", "switch"],
    "correct": "switch",
  },
];

class L4 extends StatelessWidget {
  const L4({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l4);
  }
}
