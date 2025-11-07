import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> ioSlides = [
  {
    "title": "Introduction to Input and Output",
    "points": [
      "Input/Output (I/O) is how your program communicates with the user.",
      "Input: Getting data from the user (e.g., keyboard).",
      "Output: Displaying data to the user (e.g., on the screen).",
      "In Python, `input()` is used for input, and `print()` for output.",
      "These are essential for interactive programs.",
    ],
  },
  {
    "title": "Using print() for Output",
    "points": [
      "print() displays text, numbers, or variables on screen.",
      "You can print multiple items by separating them with commas.",
      "It automatically adds a space between items and a newline at the end.",
      "Useful for debugging and user messages.",
    ],
    "code":
        "print(\"Hello, World!\")\n\nname = \"Alice\"\nage = 25\nprint(\"Welcome,\", name, \"you are\", age) # Welcome, Alice you are 25",
  },
  {
    "title": "Formatting Output",
    "points": [
      "Formatted output makes results look cleaner.",
      "Use f-strings for modern and simple formatting.",
      "Place variables inside curly braces {} in f-strings.",
      "F-strings are the recommended way to format strings in modern Python.",
    ],
    "code":
        "name = \"Bob\"\nage = 25\n\n# Using an f-string for clean output\nprint(f\"My name is {name} and I am {age} years old.\")",
  },
  {
    "title": "Using input() for Input",
    "points": [
      "input() takes user input as a string.",
      "You can pass a message (prompt) inside input().",
      "Always returns text, even if numbers are entered.",
      "The program will pause and wait for the user to type something and press Enter.",
    ],
    "code":
        "user_name = input(\"What is your name? \")\nprint(f\"Hello, {user_name}!\")",
  },
  {
    "title": "Converting Input Types",
    "points": [
      "input() always returns a string by default.",
      "Use int() or float() to convert to numbers.",
      "This is crucial for performing mathematical calculations.",
      "If the input cannot be converted (e.g., text instead of a number), it will cause a `ValueError`.",
    ],
    "code":
        "age_str = input(\"Enter your age: \")\nage_num = int(age_str)\n\nprint(f\"Next year, you will be {age_num + 1} years old.\")",
  },
  {
    "title": "Multiple Inputs",
    "points": [
      "Take multiple inputs in one line using split().",
      "split() divides input by spaces by default.",
      "map() helps convert input values to integers.",
      "Great for handling multiple values quickly.",
    ],
    "code":
        "# User enters '10 20'\nx, y = input(\"Enter two numbers separated by a space: \").split()\n\nprint(f\"First number: {x}\")\nprint(f\"Second number: {y}\")",
  },
  {
    "title": "Advanced Output Options",
    "points": [
      "print() has optional parameters like sep and end.",
      "sep controls separator between values.",
      "end controls what appears at the end (default is new line).",
      "This makes output more flexible.",
    ],
    "code":
        "# Using a custom separator\nprint(\"Python\", \"is\", \"fun\", sep=\"-\") # Python-is-fun\n\n# Printing without a newline at the end\nprint(\"Hello\", end=\" \")\nprint(\"World\") # Hello World",
  },
  {
    "title": "Practical Example: Calculator",
    "points": [
      "Combine input() and print() for real use cases.",
      "Take two numbers from user as input.",
      "Perform operations like addition, subtraction.",
      "Display results clearly using formatted output.",
    ],
    "code":
        "try:\n  x = float(input(\"Enter first number: \"))\n  y = float(input(\"Enter second number: \"))\n  print(f\"{x} + {y} = {x + y}\")\nexcept ValueError:\n  print(\"Invalid input. Please enter numbers only.\")",
  },
  {
    "title": "Best Practices with I/O",
    "points": [
      "Always provide clear prompts for input().",
      "Always convert input strings to the correct type (int, float) before doing math.",
      "Use try-except blocks to handle potential `ValueError` during type conversion.",
      "Use formatted output for readability.",
    ],
  },
  {
    "title": "Conclusion and Next Steps",
    "points": [
      "Input and output are the backbone of Python interaction.",
      "You learned print(), input(), and type conversion.",
      "Practice with small interactive programs.",
      "Next, explore decision-making with conditions and loops.",
    ],
  },
];

class InputOutputPage extends StatelessWidget {
  const InputOutputPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: ioSlides);
  }
}
