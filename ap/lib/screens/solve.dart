import 'package:flutter/material.dart';

class Question {
  final String title;
  final String instructions;
  final String sampleCases;

  Question({
    required this.title,
    required this.instructions,
    required this.sampleCases,
  });
}

class SolvePage extends StatefulWidget {
  const SolvePage({super.key});

  @override
  State<SolvePage> createState() => _SolvePageState();
}

class _SolvePageState extends State<SolvePage> {
  final double _letterSpacing = 0.6;
  final double _wordSpacing = 0.7;
  final double _lineHeight = 1.5;

  TextStyle get _titleStyle => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.7,
    wordSpacing: 1,
    height: 2,
  );

  TextStyle get _subtitleStyle => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.indigo,
    letterSpacing: 0.8,
    wordSpacing: 1,
    height: 2,
  );

  TextStyle get _bodyStyle => TextStyle(
    fontSize: 15,
    height: _lineHeight,
    letterSpacing: _letterSpacing,
    wordSpacing: _wordSpacing,
  );

  final List<Question> questions = [
    Question(
      title: "Q1. Word Frequency Counter",
      instructions:
          "Write a program that reads a paragraph and prints the top 5 most frequent words.",
      sampleCases:
          "Input: 'hello world hello python'\nOutput: hello:2, world:1, python:1",
    ),
    Question(
      title: "Q2. Simple Calculator",
      instructions:
          "Build a program that performs +, -, *, / based on user input.",
      sampleCases: "Input: 5 * 6\nOutput: 30",
    ),
    Question(
      title: "Q3. Palindrome Checker",
      instructions: "Check if a given string is a palindrome.",
      sampleCases: "Input: 'madam'\nOutput: True",
    ),
    Question(
      title: "Q4. Fibonacci Sequence",
      instructions: "Generate first N numbers of the Fibonacci sequence.",
      sampleCases: "Input: 5\nOutput: [0, 1, 1, 2, 3]",
    ),
    Question(
      title: "Q5. Temperature Converter",
      instructions:
          "Convert temperature from Celsius to Fahrenheit and vice versa.",
      sampleCases: "Input: 0C\nOutput: 32F",
    ),
    Question(
      title: "Q6. File Line Counter",
      instructions: "Count how many lines are present in a text file.",
      sampleCases: "Input: file with 3 lines\nOutput: 3",
    ),
    Question(
      title: "Q7. Prime Number Checker",
      instructions: "Check if a given number is prime.",
      sampleCases: "Input: 7\nOutput: True",
    ),
    Question(
      title: "Q8. Shopping Cart Total",
      instructions:
          "Calculate the total price from a list of items with quantities.",
      sampleCases: "Input: [('apple',2,50), ('banana',3,20)]\nOutput: 160",
    ),
    Question(
      title: "Q9. Reverse a String",
      instructions: "Reverse any given string without using slicing shortcuts.",
      sampleCases: "Input: 'python'\nOutput: 'nohtyp'",
    ),
    Question(
      title: "Q10. Count Vowels",
      instructions: "Count vowels in a given sentence.",
      sampleCases: "Input: 'Hello World'\nOutput: 3",
    ),
    Question(
      title: "Q11. Simple Interest Calculator",
      instructions: "Calculate simple interest given P, R, T.",
      sampleCases: "Input: 1000, 5, 2\nOutput: 100",
    ),
    Question(
      title: "Q12. Factorial Finder",
      instructions: "Find factorial of a given number using recursion.",
      sampleCases: "Input: 5\nOutput: 120",
    ),
    Question(
      title: "Q13. Grade Calculator",
      instructions:
          "Take marks of 5 subjects and calculate percentage + grade.",
      sampleCases: "Input: [80,90,70,60,85]\nOutput: 77% Grade:B",
    ),
    Question(
      title: "Q14. Password Strength Checker",
      instructions:
          "Check if a password contains uppercase, lowercase, digit and symbol.",
      sampleCases: "Input: 'Hello@123'\nOutput: Strong",
    ),
    Question(
      title: "Q15. Remove Duplicates",
      instructions: "Remove duplicate items from a list.",
      sampleCases: "Input: [1,2,2,3]\nOutput: [1,2,3]",
    ),
    Question(
      title: "Q16. Odd-Even Splitter",
      instructions: "Separate odd and even numbers from a list.",
      sampleCases: "Input: [1,2,3,4]\nOutput: Odd:[1,3], Even:[2,4]",
    ),
    Question(
      title: "Q17. Character Counter",
      instructions: "Count how many times each character occurs in a string.",
      sampleCases: "Input: 'banana'\nOutput: b:1,a:3,n:2",
    ),
    Question(
      title: "Q18. Multiplication Table Generator",
      instructions: "Generate multiplication table for a given number.",
      sampleCases: "Input: 3\nOutput: 3,6,9,12,15...",
    ),
    Question(
      title: "Q19. Email Extractor",
      instructions:
          "Extract all email addresses from a given text using regex.",
      sampleCases:
          "Input: 'Contact us at test@mail.com'\nOutput: ['test@mail.com']",
    ),
    Question(
      title: "Q20. To-Do List Manager",
      instructions:
          "Create a simple program to add, delete, and display tasks.",
      sampleCases:
          "Input: Add:Buy milk, Add:Read book, Delete:Buy milk\nOutput: ['Read book']",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Real World Python Examples",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.6,
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(18.0),
          itemCount: questions.length,
          itemBuilder: (context, index) {
            final question = questions[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
                border: BorderDirectional(
                  start: BorderSide(width: 4, color: Colors.deepPurpleAccent),
                ),
              ),
              margin: const EdgeInsets.only(bottom: 16.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.offline_bolt_outlined,
                          color: Colors.lightGreen,
                        ),
                        SizedBox(width: 8.0),
                        Expanded(
                          child: Semantics(
                            label: 'Question ${index + 1}: ${question.title}',
                            child: Text(question.title, style: _titleStyle),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.0),
                    Semantics(
                      label: 'Instructions for ${question.title}',
                      child: Text("Instructions:", style: _subtitleStyle),
                    ),
                    Semantics(
                      label: question.instructions,
                      child: SelectableText(
                        question.instructions,
                        style: _bodyStyle,
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Semantics(
                      label: 'Sample test cases for ${question.title}',
                      child: Text("Sample Test Cases:", style: _subtitleStyle),
                    ),
                    Semantics(
                      label: question.sampleCases,
                      child: SelectableText(
                        question.sampleCases,
                        style: _bodyStyle,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
