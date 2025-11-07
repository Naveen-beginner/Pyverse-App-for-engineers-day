import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> functionSlides = [
  {
    "title": "Introduction to Functions",
    "points": [
      "Functions are named, reusable blocks of code that perform a specific task.",
      "Think of them like a recipe: you define it once and can use it many times.",
      "They help break large programs into smaller, manageable, and more readable parts.",
      "Can take inputs (parameters) and return outputs.",
    ],
  },
  {
    "title": "Defining Functions",
    "points": [
      "Functions are defined using the def keyword.",
      "A function has a name, optional parameters inside parentheses (), and an indented code block.",
      "The 'return' statement is used to send a result back from the function.",
    ],
    "code":
        "# Defining a function named 'greet'\ndef greet(name):\n  message = f\"Hello, {name}!\"\n  return message\n\n# Calling the function and printing its return value\nprint(greet(\"Alice\"))",
  },
  {
    "title": "Calling Functions",
    "points": [
      "A function is executed by calling its name with ().",
      "Arguments are passed inside parentheses.",
      "Return values can be stored in variables.",
      "Functions can be called multiple times.",
    ],
    "code":
        "def add(a, b):\n  return a + b\n\n# Calling the function and storing the result\nsum_result = add(5, 3)\nprint(f\"The sum is: {sum_result}\")",
  },
  {
    "title": "Function Parameters",
    "points": [
      "Functions can take different kinds of parameters.",
      "Positional arguments: passed in order.",
      "Keyword arguments: passed with names.",
      "Default arguments: have a preset value if one is not provided when the function is called.",
      "Arbitrary arguments: `*args` for a tuple of arguments, `**kwargs` for a dictionary of keyword arguments.",
    ],
    "code":
        "def show_info(name, *args, **kwargs):\n  print(f'Name: {name}')\n  print('Skills:', args)\n  print('Details:', kwargs)\n\nshow_info('Alice', 'Python', 'Java', age=25, city='NY')",
  },
  {
    "title": "Return Statement",
    "points": [
      "Return statement sends results back to the caller.",
      "A function can return any data type.",
      "Multiple values can be returned as tuples.",
      "If there is no return statement, a function returns 'None' by default.",
    ],
    "code":
        "def get_dimensions(length, width):\n  area = length * width\n  perimeter = 2 * (length + width)\n  return area, perimeter\n\narea, perimeter = get_dimensions(10, 5)\nprint(f\"Area: {area}, Perimeter: {perimeter}\")",
  },
  {
    "title": "Variable Scope",
    "points": [
      "Local variables exist only inside functions.",
      "Global variables can be accessed everywhere.",
      "global keyword allows modifying global variables.",
      "Prefer local variables for safe coding.",
    ],
    "code":
        "global_var = 10  # Global scope\n\ndef my_function():\n  local_var = 5  # Local scope\n  print(f\"Inside function: {global_var}\")\n\nmy_function()\n# print(local_var) # This would cause an error",
  },
  {
    "title": "Lambda Functions",
    "points": [
      "Lambda functions are anonymous (no name).",
      "Used for short, simple operations.",
      "Written using lambda keyword.",
      "Often used with functions like map(), filter(), and sorted().",
    ],
    "code":
        "# A lambda function that squares a number\nsquare = lambda x: x * x\nprint(square(5)) # Output: 25",
  },
  {
    "title": "Recursive Functions",
    "points": [
      "A function can call itself inside its body.",
      "Useful for repetitive tasks like factorial, Fibonacci.",
      "Must have a base case to avoid infinite loop.",
      "Efficient for problems with smaller subproblems.",
    ],
    "code":
        "def factorial(n):\n  # Base case to stop recursion\n  if n == 0:\n    return 1\n  # Recursive step\n  else:\n    return n * factorial(n - 1)\n\nprint(factorial(5)) # Output: 120",
  },
  {
    "title": "Built-in Functions",
    "points": [
      "Python provides many ready-made functions.",
      "Examples: len(), sum(), max(), min(), type().",
      "They save time and make your code more concise.",
      "Users can combine built-in and custom functions.",
    ],
    "code": "numbers = [1, 2, 3, 4]\nprint(len(numbers))\nprint(sum(numbers))",
  },
  {
    "title": "Practical Applications",
    "points": [
      "Functions improve code reuse and reduce repetition.",
      "Essential for organizing code in web apps, data analysis, and automation scripts.",
      "Used to create custom tools and utilities for your projects.",
      "Encourage modular programming, making code easier to test and debug.",
    ],
    "code":
        "# A utility function to format a name\ndef format_name(first, last):\n\treturn f'{first.capitalize()} {last.capitalize()}'\n\nfull_name = format_name('john', 'doe')\nprint(full_name) # Output: John Doe",
  },
  {
    "title": "Conclusion on Functions",
    "points": [
      "Functions are the backbone of Python programming.",
      "They improve clarity, reusability, and efficiency.",
      "Mastering parameters and return values is crucial.",
      "Practice writing functions daily for confidence.",
    ],
  },
];

class FunctionsPage extends StatelessWidget {
  const FunctionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: functionSlides);
  }
}
