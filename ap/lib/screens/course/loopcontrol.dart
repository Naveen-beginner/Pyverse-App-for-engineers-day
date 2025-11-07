import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> loopControlSlides = [
  {
    "title": "Introduction to Loop Control",
    "points": [
      "Loop control statements change the normal flow of loops.",
      "They help in managing iterations more effectively.",
      "Python provides break, continue, and else with loops.",
      "These controls make loops flexible and powerful.",
    ],
  },
  {
    "title": "Break Statement",
    "points": [
      "The break statement immediately exits the loop.",
      "Useful when a certain condition is met early.",
      "Commonly used in search loops to stop once an item is found.",
      "Helps avoid unnecessary iterations.",
    ],
    "code": "for i in range(10):\n\tif i == 5:\n\t\tbreak\n\tprint(i)",
  },
  {
    "title": "Continue Statement",
    "points": [
      "The continue statement skips the current iteration.",
      "Execution jumps to the next loop cycle.",
      "Useful for filtering data or ignoring invalid cases within a loop.",
      "Often used with conditions to filter values.",
    ],
    "code": "for i in range(6):\n\tif i % 2 == 0:\n\t\tcontinue\n\tprint(i)",
  },
  {
    "title": "Else with Loops",
    "points": [
      "Loops in Python can have an else block.",
      "The else block runs when loop finishes normally.",
      "Does not run if loop ends with a break.",
      "Useful for search operations or final messages.",
    ],
    "code":
        "numbers = [1, 3, 5, 7]\nfor num in numbers:\n\tif num == 4:\n\t\tprint(\"Found 4!\")\n\t\tbreak\nelse:\n\t# This runs only if the loop completes without a break\n\tprint(\"4 was not found in the list.\")",
  },
  {
    "title": "Pass Statement",
    "points": [
      "The pass statement does nothing — a placeholder.",
      "Used when a statement is required syntactically, but you have no code to execute.",
      "Commonly used for creating minimal classes or as a placeholder in functions or loops that will be implemented later.",
      "Helps in writing code incrementally.",
    ],
    "code": "for i in range(5):\n\tif i == 3:\n\t\tpass\n\tprint(i)",
  },
  {
    "title": "Nested Loop Control",
    "points": [
      "Nested loops are loops inside other loops.",
      "Break affects only the nearest loop by default.",
      "Continue also works on the innermost loop.",
      "Careful design is needed for complex nesting.",
    ],
    "code":
        "for i in range(3):\n\tfor j in range(3):\n\t\tif j == 1:\n\t\t\tbreak\n\t\tprint(i, j)",
  },
  {
    "title": "Combining Controls",
    "points": [
      "break, continue, and else can be combined in one loop.",
      "They provide high flexibility in managing logic.",
      "Good for handling multiple conditions in iterations.",
      "Practice helps in mastering combined use.",
    ],
    "code":
        "for i in range(10):\n\tif i == 3:\n\t\tcontinue\n\tif i == 7:\n\t\tbreak\n\tprint(i)\nelse:\n\tprint(\"Completed!\")",
  },
  {
    "title": "Practical Applications",
    "points": [
      "Exiting early when data is found (break).",
      "Skipping invalid data during processing (continue).",
      "Displaying results only if loop ends normally (else).",
      "Creating placeholders for future logic (pass).",
    ],
    "code":
        "# Example: Skipping negative numbers\ndata = [10, -5, 20, -15, 30]\nfor item in data:\n\tif item < 0:\n\t\tcontinue\n\tprint(f'Processing {item}...')",
  },
  {
    "title": "Conclusion on Loop Control",
    "points": [
      "Loop control statements improve efficiency and clarity.",
      "break ends loops early when needed.",
      "continue skips unnecessary steps in loops.",
      "else and pass provide additional flexibility.",
      "Mastering them makes Python looping more powerful.",
    ],
  },
];

class LoopControlPage extends StatelessWidget {
  const LoopControlPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: loopControlSlides);
  }
}
