import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> l10 = [
  {
    "question": "Which keyword is used to include a module in Python?",
    "options": ["include", "require", "import", "module"],
    "correct": "import",
  },
  {
    "question":
        "In Python, a module is simply a file containing Python code. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which symbol is used to access functions from a module?",
    "options": [".", ":", "::", "#"],
    "correct": ".",
  },
  {
    "question":
        "What will be the correct syntax to import only sqrt from math module?",
    "options": [
      "import sqrt",
      "from math import sqrt",
      "import math.sqrt",
      "using math sqrt",
    ],
    "correct": "from math import sqrt",
  },
  {
    "question":
        "The 'as' keyword can be used to give a module an alias. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "What will be the output of: import math; print(math.pi)?",
    "options": ["3.14", "3.141592653589793", "Error", "pi"],
    "correct": "3.141592653589793",
  },
  {
    "question": "Which statement is true about Python modules?",
    "options": [
      "They must be compiled",
      "They are reusable",
      "They cannot contain functions",
      "They are built only for math",
    ],
    "correct": "They are reusable",
  },
  {
    "question":
        "Which method can be used to see all functions inside a module?",
    "options": ["list()", "dir()", "help()", "show()"],
    "correct": "dir()",
  },
  {
    "question":
        "Custom modules are created by writing code in a separate .py file. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "What is the file extension of a Python module?",
    "options": [".mod", ".py", ".pym", ".txt"],
    "correct": ".py",
  },
  {
    "question": "Which function provides documentation about a module?",
    "options": ["info()", "doc()", "help()", "show()"],
    "correct": "help()",
  },
  {
    "question":
        "What will be the output of: import random; print(type(random))?",
    "options": [
      "<class 'module'>",
      "<class 'function'>",
      "<class 'package'>",
      "<class 'object'>",
    ],
    "correct": "<class 'module'>",
  },
  {
    "question":
        "You can import multiple modules in one line in Python. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which import is correct to use pandas library as an alias?",
    "options": [
      "import pandas",
      "import pandas as pd",
      "import pandas = pd",
      "from pandas import pd",
    ],
    "correct": "import pandas as pd",
  },
  {
    "question":
        "If two modules have functions with the same name, which one is used?",
    "options": [
      "The last imported one",
      "The first imported one",
      "Both together",
      "None, it gives error",
    ],
    "correct": "The last imported one",
  },
  {
    "question":
        "The __name__ variable inside a module is set to '__main__' when run directly. (True/False)",
    "options": ["True", "False"],
    "correct": "True",
  },
];

class L10 extends StatelessWidget {
  const L10({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: l10);
  }
}
