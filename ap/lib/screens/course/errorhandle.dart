import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> errorHandleSlides = [
  {
    "title": "Introduction to Error Handling",
    "points": [
      "Errors occur when something goes wrong during program execution.",
      "Python provides structured ways to handle errors safely.",
      "Error handling prevents crashes and improves user experience.",
      "Handled using try, except, else, and finally blocks.",
    ],
  },
  {
    "title": "Types of Errors in Python",
    "points": [
      "Syntax Errors: mistakes in code structure.",
      "Runtime Errors: occur during program execution.",
      "Logical Errors: wrong output due to logic mistakes.",
      "Exceptions: specific errors that can be caught and handled.",
    ],
  },
  {
    "title": "What are Exceptions?",
    "points": [
      "Exceptions are events that disrupt program flow.",
      "Examples: ZeroDivisionError, ValueError, TypeError.",
      "Python allows catching and handling exceptions.",
      "Prevents program from stopping unexpectedly.",
    ],
    "code":
        "try:\n\tprint(10 / 0)\nexcept ZeroDivisionError:\n\tprint(\"Cannot divide by zero!\")",
  },
  {
    "title": "Using try and except",
    "points": [
      "try: block contains risky code that may raise errors.",
      "except: block handles specific or general exceptions.",
      "Can use multiple except blocks for different errors.",
      "Ensures program continues running smoothly.",
    ],
    "code":
        "try:\n\tnum = int(\"abc\")\nexcept ValueError:\n\tprint(\"Invalid conversion!\")",
  },
  {
    "title": "Catching Multiple Exceptions",
    "points": [
      "One try block can have multiple except clauses.",
      "Useful when handling different error types separately.",
      "Can group exceptions in a tuple for single handling.",
      "Keeps error handling organized and clear.",
    ],
    "code":
        "try:\n\tresult = 10 / int(\"abc\")\nexcept (ValueError, ZeroDivisionError):\n\tprint(\"Error occurred!\")",
  },
  {
    "title": "Using else with try-except",
    "points": [
      "else block runs only if no exception occurs.",
      "Keeps success code separate from error handling.",
      "Improves readability and program structure.",
      "Useful for safe continuation of logic.",
    ],
    "code":
        "try:\n\tnum = int(\"20\")\nexcept ValueError:\n\tprint(\"Invalid input!\")\nelse:\n\tprint(\"Conversion successful:\", num)",
  },
  {
    "title": "Using finally in Error Handling",
    "points": [
      "finally block always executes, error or not.",
      "Often used for cleanup (files, connections).",
      "Guarantees resource release and program safety.",
      "Helps avoid memory leaks or locked resources.",
    ],
    "code":
        "f = None\ntry:\n\tf = open('data.txt', 'r')\n\tdata = f.read()\n\tprint(data)\nexcept FileNotFoundError:\n\tprint('File not found!')\nfinally:\n\tif f:\n\t\tf.close()\n\tprint('Cleanup complete. File closed.')",
  },
  {
    "title": "Raising Exceptions Manually",
    "points": [
      "raise keyword is used to throw exceptions manually.",
      "Useful for enforcing rules or constraints in your code.",
      "Can raise built-in or user-defined exceptions.",
      "Ensures invalid data is caught early.",
    ],
    "code":
        "x = -5\nif x < 0:\n\traise ValueError(\"Negative value not allowed\")",
  },
  {
    "title": "Custom Exception Handling",
    "points": [
      "Developers can create their own exception classes.",
      "Inherits from Python’s Exception class.",
      "Provides meaningful error messages.",
      "Improves debugging and code clarity.",
    ],
    "code":
        "class MyError(Exception):\n\tpass\n\ntry:\n\traise MyError(\"Custom error occurred\")\nexcept MyError as e:\n\tprint(e)",
  },
  {
    "title": "Common Built-in Exceptions",
    "points": [
      "ZeroDivisionError → division by zero.",
      "ValueError → invalid value for operation.",
      "TypeError → incompatible data types.",
      "IndexError → accessing a list with an out-of-bounds index.",
      "FileNotFoundError → file not available.",
      "KeyError → accessing a dictionary with a non-existent key.",
    ],
  },
  {
    "title": "Best Practices in Error Handling",
    "points": [
      "Be specific: catch only the exceptions you expect.",
      "Avoid broad `except:` clauses which can hide bugs.",
      "Use meaningful error messages for debugging.",
      "Always clean up resources with finally.",
      "Log exceptions for later analysis instead of just printing.",
      "Raise exceptions where input validation fails.",
    ],
  },
  {
    "title": "Applications of Error Handling",
    "points": [
      "Used in file handling and database connections.",
      "Essential in user input validation.",
      "Critical in APIs and web applications.",
      "Handling network errors like timeouts or connection issues.",
      "Ensures stability in production environments.",
    ],
  },
  {
    "title": "Conclusion on Error Handling",
    "points": [
      "Error handling makes programs robust and reliable.",
      "Python provides flexible try-except-else-finally blocks.",
      "Custom exceptions give better control.",
      "Mastering error handling builds confidence in coding.",
    ],
  },
];

class ErrorHandlingPage extends StatelessWidget {
  const ErrorHandlingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: errorHandleSlides);
  }
}
