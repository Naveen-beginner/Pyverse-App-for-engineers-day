import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l11 = [
  {
    "question": "Which function is commonly used to open files in Python?",
    "options": ["file()", "open()", "load()", "read()"],
    "correct": "open()",
  },
  {
    "question": "What is the default mode if you do not specify it in open()?",
    "options": ["read mode", "write mode", "append mode", "binary mode"],
    "correct": "read mode",
  },
  {
    "question": "Which file mode will overwrite the existing file content?",
    "options": ["w", "r", "a", "rb"],
    "correct": "w",
  },
  {
    "question": "True or False: 'a' mode adds new data at the end of the file.",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which method returns the entire file content as a single string?",
    "options": ["read()", "readline()", "readlines()", "get()"],
    "correct": "read()",
  },
  {
    "question":
        "What error occurs if you open a non-existent file in read mode?",
    "options": [
      "IOError",
      "FileNotFoundError",
      "ValueError",
      "PermissionError",
    ],
    "correct": "FileNotFoundError",
  },
  {
    "question": "Which method reads only one line at a time from a file?",
    "options": ["read()", "readline()", "readlines()", "line()"],
    "correct": "readline()",
  },
  {
    "question": "True or False: close() is used to properly close a file.",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which mode allows both reading and writing without truncating?",
    "options": ["rw", "r+", "w+", "a+"],
    "correct": "r+",
  },
  {
    "question": "What does write() do in Python file handling?",
    "options": [
      "Adds new line",
      "Writes a string to the file",
      "Reads the file",
      "Deletes the file",
    ],
    "correct": "Writes a string to the file",
  },
  {
    "question": "Which method returns all lines as a list?",
    "options": ["read()", "readline()", "readlines()", "list()"],
    "correct": "readlines()",
  },
  {
    "question":
        "True or False: Using 'with open()' ensures automatic file closing.",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which file mode creates a new file and raises error if it exists?",
    "options": ["w", "r", "a", "x"],
    "correct": "x",
  },
  {
    "question": "Which module is best for file copying in Python?",
    "options": ["sys", "os", "shutil", "file"],
    "correct": "shutil",
  },
  {
    "question": "True or False: tell() returns the current file position.",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which method moves the file pointer to a given position?",
    "options": ["seek()", "goto()", "move()", "shift()"],
    "correct": "seek()",
  },
];

class L11 extends StatelessWidget {
  const L11({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l11);
  }
}
