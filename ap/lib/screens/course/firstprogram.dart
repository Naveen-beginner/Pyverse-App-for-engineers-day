import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> pythonSlides = [
  {
    "title": "Introduction to Basic Programs",
    "points": [
      "Learning Python is best done by writing simple, small programs.",
      "Starting with basic scripts helps build confidence and understanding.",
      "Each program we'll look at focuses on one key concept at a time.",
      "We’ll progress step-by-step from the easiest concepts to more advanced ones.",
    ],
  },
  {
    "title": "Hello World Program",
    "points": [
      "The simplest Python program prints text to the screen.",
      "It helps you check if Python is working correctly.",
      "The `print()` function is used to display messages or values.",
      "This is the traditional first step for anyone learning a new programming language.",
    ],
    "code": "print(\"Hello, World!\")",
  },
  {
    "title": "Variables and Printing",
    "points": [
      "Variables store values like numbers or text.",
      "You can print them using the print() function.",
      "Python is dynamically typed, so you don't need to declare a variable's type beforehand.",
      "Try combining text and variables together.",
    ],
    "code":
        "name = \"Alice\"\nage = 20\nprint(\"Name:\", name)\nprint(\"Age:\", age)",
  },
  {
    "title": "Taking User Input",
    "points": [
      "Use input() function to take input from the user.",
      "Input is always read as a string.",
      "You can convert the input string into numbers using `int()` or `float()` if needed.",
      "This makes your programs interactive.",
      "Displaying a prompt inside `input()` guides the user.",
    ],
    "code":
        "user_name = input(\"Enter your name: \")\nprint(\"Hello,\", user_name)",
  },
  {
    "title": "Simple Arithmetic",
    "points": [
      "Python can perform basic math operations.",
      "Operators: +, -, *, /, % (modulus), ** (power).",
      "You can store the results of calculations in variables for later use.",
      "This is great for building calculators or any program involving simple logic.",
    ],
    "code":
        "a = 10\nb = 3\nprint(\"Sum:\", a + b)\nprint(\"Difference:\", a - b)\nprint(\"Product:\", a * b)\nprint(\"Quotient:\", a / b)",
  },
  {
    "title": "If-Else Conditions",
    "points": [
      "Conditions let programs make decisions.",
      "`if` checks a condition, and `else` handles the case where the condition is not met.",
      "Use comparison operators like `==`, `!=`, `>`, `<` to form conditions.",
      "Helps create simple decision-based programs.",
    ],
    "code":
        "num = int(input(\"Enter a number: \"))\nif num % 2 == 0:\n\tprint(\"Even number\")\nelse:\n\tprint(\"Odd number\")",
  },
  {
    "title": "Loops - Repeating Code",
    "points": [
      "Loops let you repeat tasks easily.",
      "for loop works with ranges or sequences.",
      "while loop runs as long as a condition is true.",
      "Loops are useful for counting, printing items in a list, or automating repetitive tasks.",
    ],
    "code": "for i in range(5):\n\tprint(\"Iteration\", i)",
  },
  {
    "title": "Working with Strings",
    "points": [
      "Strings are text values in Python.",
      "They support slicing, indexing, and methods.",
      "Common methods include `upper()`, `lower()`, `replace()`, and `split()`.",
      "Strings are fundamental for handling user input and displaying output.",
    ],
    "code":
        "text = \"Python is fun\"\nprint(text.upper())\nprint(text.lower())\nprint(text.replace(\"fun\", \"easy\"))",
  },
  {
    "title": "Lists and Iteration",
    "points": [
      "Lists hold multiple values in one variable.",
      "Access items by index starting from 0.",
      "You can use loops to process all items in a list efficiently.",
      "Lists are one of the most flexible and commonly used data structures in Python.",
    ],
    "code":
        "fruits = [\"apple\", \"banana\", \"cherry\"]\nfor fruit in fruits:\n\tprint(fruit)",
  },
  {
    "title": "Functions for Reusable Code",
    "points": [
      "Functions group code into reusable blocks.",
      "They are defined with the def keyword.",
      "Functions can take inputs (arguments) and produce outputs (return values).",
      "This encourages clean, organized, and structured coding.",
      "Avoids repeating the same code multiple times.",
    ],
    "code":
        "def greet(name):\n\tprint(\"Hello,\", name)\n\ngreet(\"Alice\")\ngreet(\"Bob\")",
  },
  {
    "title": "Conclusion and Next Steps",
    "points": [
      "You learned basic Python programs step by step.",
      "Practice each example to gain confidence.",
      "Experiment by changing values and logic.",
      "Next, explore file handling, libraries, and projects.",
    ],
    "code":
        "# Challenge: Write a program that asks for a number\n# and prints its square.\n\nnum = int(input('Enter a number: '))\nsquare = num * num\nprint(f'The square of {num} is {square}.')",
  },
];

class FirstProgramPage extends StatelessWidget {
  const FirstProgramPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: pythonSlides);
  }
}
