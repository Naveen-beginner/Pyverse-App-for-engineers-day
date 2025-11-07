import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l7 = [
  {
    "question":
        "Which of the following is used to find the length of a string in Python?",
    "options": ["count()", "size()", "len()", "length()"],
    "correct": "len()",
  },
  {
    "question": "Strings in Python are immutable. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "What will be the output of: 'hello'.upper()?",
    "options": ["HELLO", "Hello", "hello", "Error"],
    "correct": "HELLO",
  },
  {
    "question":
        "Which method is used to remove whitespace from the beginning and end of a string?",
    "options": ["trim()", "strip()", "cut()", "remove()"],
    "correct": "strip()",
  },
  {
    "question": "What will 'Python'.lower() return?",
    "options": ["python", "PYTHON", "Python", "Error"],
    "correct": "python",
  },
  {
    "question":
        "The '+' operator can be used to join two strings in Python. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which method is used to replace part of a string with another string?",
    "options": ["change()", "replace()", "swap()", "update()"],
    "correct": "replace()",
  },
  {
    "question": "What will be the output of: 'hello world'.title()?",
    "options": ["Hello world", "Hello World", "HELLO WORLD", "error"],
    "correct": "Hello World",
  },
  {
    "question": "Which method checks if all characters in a string are digits?",
    "options": ["isalpha()", "isdigit()", "isnumeric()", "isdecimal()"],
    "correct": "isdigit()",
  },
  {
    "question": "Strings can be indexed and sliced in Python. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "What will be the output of: 'abc' * 3?",
    "options": ["abcabcabc", "abc3", "Error", "3abc"],
    "correct": "abcabcabc",
  },
  {
    "question":
        "Which method returns True if a string starts with a specified value?",
    "options": ["startwith()", "startswith()", "begin()", "first()"],
    "correct": "startswith()",
  },
];

class L7 extends StatelessWidget {
  const L7({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l7);
  }
}
