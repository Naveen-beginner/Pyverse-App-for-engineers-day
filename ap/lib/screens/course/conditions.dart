import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> conditionSlides = [
  {
    "title": "Introduction to Conditions",
    "points": [
      "Conditions control the flow of a Python program.",
      "They allow decisions based on True or False values.",
      "Conditions are built using if, elif, and else statements.",
      "Logical and comparison operators make decisions powerful.",
    ],
  },
  {
    "title": "If Statement",
    "points": [
      "The simplest conditional in Python.",
      "Executes a block only if the condition is True.",
      "Indentation defines the code block under if.",
      "Used for one-way decisions.",
    ],
    "code": "x = 10\nif x > 5:\n\tprint('x is greater than 5')",
  },
  {
    "title": "If-Else Statement",
    "points": [
      "Adds an alternative when condition is False.",
      "Ensures one of the blocks is always executed.",
      "Useful for binary choices.",
      "Keeps code cleaner and structured.",
    ],
    "code":
        "x = 3\nif x % 2 == 0:\n\tprint('Even number')\nelse:\n\tprint('Odd number')",
  },
  {
    "title": "Elif Statement",
    "points": [
      "Short for 'else if' in Python.",
      "Allows multiple conditions to be checked in sequence.",
      "Only one matching block executes.",
      "Avoids nested if-else structures.",
    ],
    "code":
        "marks = 75\nif marks >= 90:\n\tprint('Grade A')\nelif marks >= 75:\n\tprint('Grade B')\nelse:\n\tprint('Grade C')",
  },
  {
    "title": "Nested Conditions",
    "points": [
      "An if condition inside another if statement.",
      "Used for more complex decision-making.",
      "Should be used carefully to avoid messy code.",
      "Indentation becomes deeper in nested cases.",
    ],
    "code":
        "x = 15\nif x > 10:\n\tif x < 20:\n\t\tprint('x is between 10 and 20')",
  },
  {
    "title": "Comparison Operators in Conditions",
    "points": [
      "== checks equality of values.",
      "!= checks if values are not equal.",
      "<, >, <=, >= compare numerical values.",
      "Used inside if, elif, and while conditions.",
    ],
    "code": "a, b = 5, 7\nif a != b:\n\tprint('a and b are different')",
  },
  {
    "title": "Logical Operators in Conditions",
    "points": [
      "and → True only if both conditions are True.",
      "or → True if at least one condition is True.",
      "not → Inverts the truth value of a condition.",
      "Combines multiple conditions in a single statement.",
    ],
    "code": "x = 8\nif x > 5 and x < 10:\n\tprint('x is between 5 and 10')",
  },
  {
    "title": "Ternary Conditions",
    "points": [
      "Also called conditional expressions.",
      "A compact, single-line form of an if-else statement.",
      "Improves readability for short decisions.",
      "Syntax: value_if_true if condition else value_if_false.",
      "Assigns a value to a variable based on a condition.",
    ],
    "code": "x = 12\nresult = 'Even' if x % 2 == 0 else 'Odd'\nprint(result)",
  },
  {
    "title": "Using Conditions in Loops",
    "points": [
      "Conditions guide execution inside loops.",
      "if statements can filter data in loops.",
      "break and continue often use conditions.",
      "Powerful for iteration and control.",
    ],
    "code": "for i in range(1, 6):\n\tif i == 3:\n\t\tcontinue\n\tprint(i)",
  },
  {
    "title": "Practical Uses of Conditions",
    "points": [
      "Validating user input (e.g., password check).",
      "Decision making in games (e.g., checking for collisions).",
      "Data filtering in machine learning pipelines.",
      "Controlling execution flow in automation tasks.",
      "Displaying different UI elements based on state.",
    ],
    "code":
        "password = input('Enter password: ')\nif len(password) < 8:\n\tprint('Password is too short!')\nelse:\n\tprint('Password is valid.')",
  },
  {
    "title": "Conclusion",
    "points": [
      "Conditions are core to Python programming.",
      "They enable smart decision making in code.",
      "Support from simple checks to complex logic.",
      "Mastering conditions is essential for coding interviews.",
    ],
  },
];

class ConditionsPage extends StatelessWidget {
  const ConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: conditionSlides);
  }
}
