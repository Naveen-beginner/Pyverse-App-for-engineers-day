import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> projectSlides = [
  {
    "title": "Introduction to Python Projects",
    "points": [
      "Projects are the best way to apply what you've learned.",
      "They turn theoretical knowledge into practical skill.",
      "Building projects improves your problem-solving abilities and boosts confidence.",
      "Start small and grow step by step.",
    ],
  },
  {
    "title": "Beginner: Calculator",
    "points": [
      "Takes input from the user.",
      "Performs basic operations (add, subtract, multiply, divide).",
      "Displays the result clearly.",
      "A great first project to practice variables, input/output, and basic math.",
    ],
    "code":
        "num1 = float(input('Enter first number: '))\nnum2 = float(input('Enter second number: '))\n\nprint(f'The sum is: {num1 + num2}')",
  },
  {
    "title": "Beginner: To-Do List (Console)",
    "points": [
      "Store tasks in a list.",
      "Add or remove tasks easily.",
      "Shows use of lists and loops.",
      "A simple way to practice list manipulation and loops.",
    ],
    "code":
        "tasks = []\n\ntasks.append('Learn Python basics')\ntasks.append('Build a simple calculator')\n\nprint('Your tasks:')\nfor task in tasks:\n  print(f'- {task}')",
  },
  {
    "title": "Beginner: Number Guessing Game",
    "points": [
      "Use random numbers.",
      "Ask user to guess until correct.",
      "Shows conditionals and loops.",
      "A fun, interactive game to practice using the `random` module, `while` loops, and `if` statements.",
    ],
    "code":
        "import random\n\nsecret_number = random.randint(1, 10)\nguess = int(input('Guess a number between 1 and 10: '))\n\nif guess == secret_number:\n  print('You got it!')\nelse:\n  print(f'Wrong! The number was {secret_number}')",
  },
  {
    "title": "Intermediate: File Handling",
    "points": [
      "Save data to a file.",
      "Read data back when needed.",
      "Useful for storing notes or logs.",
      "Introduces data persistence, allowing your app to remember information between runs.",
    ],
    "code":
        "# Write to a file\nwith open('my_note.txt', 'w') as f:\n  f.write('Hello from my Python app!')\n\n# Read from the file\nwith open('my_note.txt', 'r') as f:\n  content = f.read()\n  print(content)",
  },
  {
    "title": "Intermediate: Simple Contact Book",
    "points": [
      "Store names and phone numbers in a dictionary.",
      "Add, search, and display contacts.",
      "Good for learning data structures.",
      "A practical application for dictionaries and user input.",
    ],
    "code":
        "contacts = {'Alice': '123-4567', 'Bob': '567-8901'}\n\nname_to_find = input('Enter a name to search: ')\nphone_number = contacts.get(name_to_find, 'Contact not found.')\n\nprint(f'Phone: {phone_number}')",
  },
  {
    "title": "Intermediate: Rock-Paper-Scissors Game",
    "points": [
      "Play against the computer.",
      "Learn random, input, and logic.",
      "Practice if-else conditions.",
      "A classic game to practice complex conditional logic.",
    ],
    "code":
        "import random\n\noptions = ['rock', 'paper', 'scissors']\ncomputer_choice = random.choice(options)\nuser_choice = input('Enter rock, paper, or scissors: ')\n\nprint(f'Computer chose: {computer_choice}')\n# (Add if/elif/else logic here to determine the winner)",
  },
  {
    "title": "Intermediate: Basic Quiz App",
    "points": [
      "Ask multiple-choice questions.",
      "Check answers and give score.",
      "Good for loops and conditions.",
      "A fun way to use dictionaries to store questions and answers, and loops to iterate through them.",
    ],
    "code":
        "quiz = {'What is 2+2?': '4', 'Capital of France?': 'Paris'}\nscore = 0\n\nfor question, answer in quiz.items():\n  user_answer = input(question + ' ')\n  if user_answer.lower() == answer.lower():\n    score += 1\n\nprint(f'Your final score is: {score}')",
  },
  {
    "title": "Portfolio for Practice",
    "points": [
      "Save all your small projects in one folder.",
      "Upload to GitHub for sharing.",
      "Keep README files simple and clear.",
      "Shows your growth as a Python learner.",
    ],
  },
  {
    "title": "Tips for Beginners",
    "points": [
      "Focus on small steps, not big projects.",
      "Understand logic before adding complexity.",
      "Practice regularly to improve.",
      "Ask questions and explore new ideas.",
    ],
  },
  {
    "title": "Conclusion",
    "points": [
      "Start with simple projects first.",
      "Move slowly to intermediate challenges.",
      "Projects make learning fun and practical.",
      "Confidence grows with practice.",
    ],
  },
];

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: projectSlides);
  }
}
