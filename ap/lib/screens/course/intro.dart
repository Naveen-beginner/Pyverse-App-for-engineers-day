import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> introSlides = [
  {
    "title": "What is Python?",
    "points": [
      "Python is a high-level, interpreted programming language.",
      "Created by Guido van Rossum and first released in 1991.",
      "Its design philosophy emphasizes code readability with its notable use of significant indentation.",
      "It focuses on simplicity, allowing developers to write programs with fewer lines than some other languages.",
      "Popular across web, data science, AI, and automation.",
    ],
  },
  {
    "title": "Key Features of Python",
    "points": [
      "Easy-to-read syntax, similar to plain English.",
      "Cross-platform: works on Windows, macOS, Linux.",
      "Large standard library with built-in modules.",
      "Supports multiple programming paradigms: OOP, functional, procedural.",
      "Open-source and free to use.",
    ],
  },
  {
    "title": "Why Learn Python?",
    "points": [
      "Beginner-friendly with simple learning curve.",
      "Huge community support and tutorials.",
      "Widely used in trending fields like AI and ML.",
      "Versatile enough for web, desktop, and scripting applications.",
      "Excellent for rapid prototyping and productivity.",
    ],
  },
  {
    "title": "Basic Python Example",
    "points": [
      "Let's look at a simple program in Python.",
      "This program prints a greeting message.",
      "Notice the clean and minimal syntax.",
      "No need to declare variable types explicitly.",
    ],
    "code": "print(\"Hello, Python World!\")",
  },
  {
    "title": "Applications of Python",
    "points": [
      "Web development with frameworks like Django and Flask.",
      "Data science, machine learning, and AI libraries.",
      "Scientific and numeric computing.",
      "Automation and scripting for daily tasks.",
      "Game development, networking, and cyber security tools.",
    ],
  },
  {
    "title": "The Python Ecosystem",
    "points": [
      "Python's strength comes from its vast ecosystem of libraries.",
      "NumPy & Pandas for data science.",
      "TensorFlow & PyTorch for machine learning.",
      "Django & Flask for web development.",
      "Matplotlib & Seaborn for data visualization.",
      "This rich ecosystem accelerates development significantly.",
    ],
  },
  {
    "title": "Python in Career & Industry",
    "points": [
      "High demand in tech companies worldwide.",
      "Essential for roles in data science and AI.",
      "Valuable for backend and full-stack developers.",
      "Used in startups, enterprises, and research labs.",
    ],
  },
  {
    "title": "Getting Started with Python",
    "points": [
      "Install Python from python.org or Anaconda distribution.",
      "Use IDEs like PyCharm, VS Code, or Jupyter Notebook.",
      "Practice with simple scripts and small projects.",
      "Explore online resources and documentation.",
    ],
    "code": "name = input(\"Enter your name: \")\nprint(f\"Welcome, {name}!\")",
  },
  {
    "title": "Conclusion & Next Steps",
    "points": [
      "Python is simple, powerful, and versatile.",
      "A great first language for beginners.",
      "Opens doors to data, AI, and web development.",
      "Start small, build projects, and grow your skills.",
    ],
  },
];

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: introSlides);
  }
}
