import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> customModulesSlides = [
  {
    "title": "Introduction to Custom Modules",
    "points": [
      "A module is a Python file containing functions and variables you can use in other files.",
      "Creating your own modules allows you to organize code and reuse it easily.",
      "A module is simply a '.py' file containing functions, classes, or variables.",
      "Helps in organizing large projects into smaller, manageable parts.",
    ],
  },
  {
    "title": "Creating a Custom Module",
    "points": [
      "Write your functions, classes, or constants in a Python file.",
      "Save the file with a '.py' extension (e.g., `my_helpers.py`).",
      "The file itself becomes a reusable module.",
      "You can then import this file into another script to use its contents.",
    ],
    "code":
        "# Contents of my_helpers.py\ndef greet(name):\n  return f\"Hello, {name}!\"\n\nPI = 3.14159",
  },
  {
    "title": "Importing a Custom Module",
    "points": [
      "Use 'import module_name' to include it in your project.",
      "Access functions using dot notation (module.function()).",
      "Use 'from module import function' to import specific items.",
      "Modules must be in the same directory or Python path.",
    ],
    "code":
        "# In your main script (e.g., main.py)\nimport my_helpers\n\nprint(my_helpers.greet(\"Alice\"))\nprint(f\"The value of PI is {my_helpers.PI}\")",
  },
  {
    "title": "Using Aliases in Custom Modules",
    "points": [
      "Aliases make module names shorter and easier to use.",
      "Use 'import module as alias'.",
      "Avoids repetition when calling functions.",
      "Common in large-scale projects.",
    ],
    "code": "import mymodule as mm\nprint(mm.greet(\"Bob\"))",
  },
  {
    "title": "Custom Math Module Example",
    "points": [
      "You can create your own math helper functions.",
      "Add operations like square, cube, factorial, etc.",
      "Useful when default math library is not enough.",
      "Encourages reusable code for scientific apps.",
    ],
    "code": "def square(n):\n\treturn n*n\n\ndef cube(n):\n\treturn n*n*n",
  },
  {
    "title": "Custom String Utility Module",
    "points": [
      "Custom string modules handle text formatting.",
      "Functions: reverse, capitalize, remove spaces, etc.",
      "Helps in data cleaning and text preprocessing.",
      "Saves time in text-heavy projects.",
    ],
    "code":
        "# In a file named 'text_utils.py'\ndef reverse_string(s):\n  return s[::-1]\n\ndef count_vowels(s):\n  vowels = 'aeiou'\n  return sum(1 for char in s.lower() if char in vowels)",
  },
  {
    "title": "Custom File Handling Module",
    "points": [
      "Encapsulates file read/write operations.",
      "Functions for reading text, writing data, appending content.",
      "Prevents code duplication across projects.",
      "Useful for automation and logging.",
    ],
    "code":
        "# In a file named 'file_manager.py'\ndef write_to_file(filename, content):\n  with open(filename, 'w') as f:\n    f.write(content)",
  },
  {
    "title": "Custom Database Connector Module",
    "points": [
      "Encapsulates database connection logic.",
      "Functions for connecting, querying, and closing DB.",
      "Useful for SQLite, MySQL, PostgreSQL, etc.",
      "Keeps database code separate from main app.",
    ],
    "code":
        "# In a file named 'db.py'\nimport sqlite3\n\ndef connect_db(db_name):\n  \"\"\"Connects to an SQLite database.\"\"\"\n  return sqlite3.connect(db_name)",
  },
  {
    "title": "Custom Logging Module",
    "points": [
      "Centralizes logging functionality for projects.",
      "Functions to log info, errors, and warnings.",
      "Helps in debugging and monitoring applications.",
      "Reusable across multiple scripts.",
    ],
    "code":
        "# In a file named 'logger.py'\nimport datetime\n\ndef log(message, level=\"INFO\"):\n  timestamp = datetime.datetime.now()\n  print(f\"{timestamp} [{level}] - {message}\")",
  },
  {
    "title": "Organizing Custom Modules into Packages",
    "points": [
      "A package is a collection of modules inside a folder.",
      "Must contain an __init__.py file to be recognized.",
      "Allows grouping modules by functionality.",
      "Example: utils/ → math.py, strings.py, files.py.",
    ],
  },
  {
    "title": "Best Practices in Custom Modules",
    "points": [
      "Use meaningful names for modules and functions.",
      "Keep modules small and focused on a single task.",
      "Add comments and docstrings for readability.",
      "Reuse custom modules across projects for efficiency.",
    ],
  },
  {
    "title": "Conclusion on Custom Modules",
    "points": [
      "Custom modules promote code reusability and organization.",
      "They make large applications easier to maintain.",
      "Packages allow modular and scalable project design.",
      "Mastering custom modules boosts productivity and confidence.",
    ],
  },
];

class CustomModulesPage extends StatelessWidget {
  const CustomModulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: customModulesSlides);
  }
}
