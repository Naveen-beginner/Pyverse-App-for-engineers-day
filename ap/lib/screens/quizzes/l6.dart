import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l6 = [
  {
    "question": "Which of the following is a mutable data type in Python?",
    "options": ["list", "tuple", "str", "int"],
    "correct": "list",
  },
  {
    "question": "Tuples in Python are immutable. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which symbol is used to create a set in Python?",
    "options": ["()", "[]", "{}", "<>"],
    "correct": "{}",
  },
  {
    "question": "Dictionaries in Python store data as:",
    "options": ["key-value pairs", "only values", "only keys", "lists"],
    "correct": "key-value pairs",
  },
  {
    "question": "What will be the output of: len([1, 2, 3, 4])?",
    "options": ["3", "4", "5", "Error"],
    "correct": "4",
  },
  {
    "question": "In a dictionary, keys must be unique. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which method is used to add an element to a list?",
    "options": ["append()", "add()", "insert()", "push()"],
    "correct": "append()",
  },
  {
    "question": "What will be the output of: (1, 2, 3) + (4, 5)?",
    "options": ["Error", "(1, 2, 3, 4, 5)", "(1, 2, 3)(4, 5)", "(1, 2, 34, 5)"],
    "correct": "(1, 2, 3, 4, 5)",
  },
  {
    "question": "Sets in Python allow duplicate elements. (True/False)",
    "options": ["True", "False"],
    "correct": "False",
  },
  {
    "question": "Which method removes all elements from a dictionary?",
    "options": ["delete()", "clear()", "remove()", "pop()"],
    "correct": "clear()",
  },
  {
    "question": "Lists in Python are defined using:",
    "options": ["{}", "[]", "()", "<>"],
    "correct": "[]",
  },
  {
    "question": "What will be the output of: type({1, 2, 3})?",
    "options": [
      "<class 'list'>",
      "<class 'tuple'>",
      "<class 'set'>",
      "<class 'dict'>",
    ],
    "correct": "<class 'set'>",
  },
  {
    "question":
        "You can access dictionary values using their keys. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which method is used to add a key-value pair in a dictionary?",
    "options": ["insert()", "add()", "update()", "append()"],
    "correct": "update()",
  },
  {
    "question": "What will be the output of: my_list = [1,2,3]; my_list[0]?",
    "options": ["1", "2", "3", "Error"],
    "correct": "1",
  },
  {
    "question": "Tuples are defined using square brackets []. (True/False)",
    "options": ["True", "False"],
    "correct": "False",
  },
  {
    "question": "Which method is used to remove an item from a set?",
    "options": [
      "remove()",
      "delete()",
      "discard()",
      "Both remove() and discard()",
    ],
    "correct": "Both remove() and discard()",
  },
  {
    "question":
        "What will be the output of: dict1 = {'a':1, 'b':2}; dict1['a']?",
    "options": ["'a'", "1", "2", "Error"],
    "correct": "1",
  },
  {
    "question":
        "Lists can store different types of data together. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which data type is ordered and immutable?",
    "options": ["list", "tuple", "set", "dict"],
    "correct": "tuple",
  },
];

class L6 extends StatelessWidget {
  const L6({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l6);
  }
}
