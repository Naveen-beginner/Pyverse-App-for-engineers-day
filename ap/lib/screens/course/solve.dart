import 'package:flutter/material.dart';

class SolvePage extends StatelessWidget {
  const SolvePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: const Text(
            'Python Questions',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 20,
              letterSpacing: 0.6,
              wordSpacing: 0.7,
              color: Colors.black,
            ),
          ),
          backgroundColor: Colors.white,
          centerTitle: true,
          elevation: 1,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('1️. Basics'),
              _buildParagraph(
                'These are simple questions to test understanding of Python syntax and fundamental concepts.',
              ),
              _buildQuestion(
                'Q1: Write a Python program to print "Hello, World!"',
              ),
              _buildQuestion(
                'Q2: Declare two variables x=10, y=5 and print their sum.',
              ),
              _buildQuestion(
                'Q3: What is the output of: print(10//3) and print(10%3)?',
              ),

              _buildSectionTitle('2️. Data Structures'),
              _buildParagraph(
                'Questions to practice lists, tuples, sets, and dictionaries.',
              ),
              _buildQuestion(
                'Q4: Create a list of numbers [1,2,3,4,5] and print the sum using Python code.',
              ),
              _buildQuestion(
                'Q5: Given a dictionary: {"a":1,"b":2}, add a key "c" with value 3.',
              ),
              _buildQuestion(
                'Q6: Remove duplicates from the list [1,2,2,3,3,3,4] using a set.',
              ),

              _buildSectionTitle('3️. Loops & Conditionals'),
              _buildParagraph(
                'These questions involve iteration and decision-making in Python.',
              ),
              _buildQuestion(
                'Q7: Write a Python program to print all even numbers from 1 to 20.',
              ),
              _buildQuestion('Q8: Check if a given number is prime.'),
              _buildQuestion(
                'Q9: Write a program to calculate factorial of a number using a loop.',
              ),

              _buildSectionTitle('4️. Functions & Modules'),
              _buildParagraph(
                'Questions to test understanding of functions, parameters, and modules.',
              ),
              _buildQuestion(
                'Q10: Write a function that takes a number and returns its square.',
              ),
              _buildQuestion(
                'Q11: Import the math module and calculate the square root of 81.',
              ),
              _buildQuestion(
                'Q12: Write a function to check if a string is a palindrome.',
              ),

              _buildSectionTitle('5️. Real-world Examples'),
              _buildParagraph(
                'These are practical examples that combine multiple concepts.',
              ),
              _buildQuestion(
                'Q13: Write a program to count the frequency of each word in a given sentence.',
              ),
              _buildQuestion(
                'Q14: Given a list of dictionaries representing students and their marks, find the student with the highest marks.',
              ),
              _buildQuestion(
                'Q15: Read numbers from a file and calculate their average.',
              ),

              SizedBox(height: 30), // extra padding at bottom
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
          letterSpacing: 0.6,
          wordSpacing: 0.7,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 16,
          color: Colors.black87,
          letterSpacing: 0.6,
          wordSpacing: 0.7,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildQuestion(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.deepPurple[50],
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(2, 2)),
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 15,
          color: Colors.deepPurple,
          letterSpacing: 0.6,
          wordSpacing: 0.7,
          height: 1.5,
        ),
      ),
    );
  }
}
