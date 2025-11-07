import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> loopsSlide = [
  {
    "title": "Introduction to Loops in Python",
    "points": [
      "Loops are used to repeat a block of code multiple times.",
      "They help in reducing code duplication and increasing efficiency.",
      "Python mainly supports two types of loops: for and while.",
      "Additional keywords like break, continue, and else enhance loop control.",
    ],
  },
  {
    "title": "For Loop Basics",
    "points": [
      "The for loop is used to iterate over sequences (list, tuple, string, range).",
      "It automatically stops when the sequence ends.",
      "Syntax: for variable in sequence: block of code.",
      "Commonly used with range() for numeric iterations.",
    ],
    "code": "for i in range(5):\n\tprint(i)",
  },
  {
    "title": "While Loop Basics",
    "points": [
      "The while loop repeats as long as the condition is True.",
      "Used when the number of iterations is unknown in advance.",
      "Risk of infinite loop if condition never becomes False.",
      "Syntax: while condition: block of code.",
    ],
    "code": "count = 0\nwhile count < 5:\n\tprint(count)\n\tcount += 1",
  },
  {
    "title": "Range Function in Loops",
    "points": [
      "range() generates a sequence of numbers for looping.",
      "Syntax: range(start, stop, step).",
      "Default start is 0, step is 1.",
      "Useful for controlled iterations with steps.",
    ],
    "code": "for i in range(2, 10, 2):\n\tprint(i)",
  },
  {
    "title": "Loop with Strings",
    "points": [
      "For loops can iterate through characters in a string.",
      "Each iteration processes one character at a time.",
      "Useful for text processing and analysis.",
      "Works with any iterable object in Python.",
    ],
    "code": "word = \"Python\"\nfor char in word:\n\tprint(char)",
  },
  {
    "title": "Nested Loops",
    "points": [
      "A loop inside another loop is called a nested loop.",
      "Outer loop controls rows, inner loop controls columns.",
      "Useful in working with matrices, patterns, and grids.",
      "Can be combined with conditions for complex logic.",
    ],
    "code": "for i in range(3):\n\tfor j in range(2):\n\t\tprint(i, j)",
  },
  {
    "title": "Break Statement",
    "points": [
      "The break statement exits the loop immediately.",
      "Useful when a condition is met early.",
      "Works in both for and while loops.",
      "Helps in stopping infinite or unnecessary iterations.",
    ],
    "code": "for i in range(10):\n\tif i == 5:\n\t\tbreak\n\tprint(i)",
  },
  {
    "title": "Continue Statement",
    "points": [
      "The continue statement skips the current iteration.",
      "Execution jumps to the next loop cycle.",
      "Helps in ignoring unwanted cases.",
      "Often used with conditional checks.",
    ],
    "code": "for i in range(6):\n\tif i % 2 == 0:\n\t\tcontinue\n\tprint(i)",
  },
  {
    "title": "Else with Loops",
    "points": [
      "Loops can have an else block in Python.",
      "The else block runs when loop finishes normally.",
      "Does not run if the loop is exited using break.",
      "Useful for search problems and final messages.",
    ],
    "code":
        "for i in range(5):\n\tprint(i)\nelse:\n\tprint(\"Loop finished!\")",
  },
  {
    "title": "Infinite Loops",
    "points": [
      "A loop that never ends is called an infinite loop.",
      "Commonly created with while True.",
      "Should always have a break condition to stop.",
      "Useful in servers, games, or continuous processes.",
    ],
    "code":
        "while True:\n\tcmd = input(\"Enter 'exit' to stop: \")\n\tif cmd == 'exit':\n\t\tbreak",
  },
  {
    "title": "List Comprehensions",
    "points": [
      "A concise and readable way to create lists.",
      "Combines a for loop and list creation into one line.",
      "Often faster than traditional for loops.",
      "Syntax: [expression for item in iterable if condition].",
    ],
    "code":
        "# Create a list of squares for even numbers from 0 to 9\nsquares = [x*x for x in range(10) if x % 2 == 0]\nprint(squares) # [0, 4, 16, 36, 64]",
  },
  {
    "title": "Practical Uses of Loops",
    "points": [
      "Processing user input repeatedly.",
      "Iterating through lists, tuples, and dictionaries.",
      "Creating patterns or tables.",
      "Automating repetitive tasks.",
      "Reading lines from a file one by one.",
    ],
  },
  {
    "title": "Conclusion on Loops",
    "points": [
      "Loops make Python powerful for repetitive tasks.",
      "for loops are best for known sequences.",
      "while loops are best for unknown conditions.",
      "Practice with patterns, tables, and user input to master loops.",
    ],
  },
];

class LoopsPage extends StatelessWidget {
  const LoopsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: loopsSlide);
  }
}
