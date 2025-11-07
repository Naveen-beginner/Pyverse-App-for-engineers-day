import 'package:flutter/material.dart';

class MathForPythonScreen extends StatelessWidget {
  const MathForPythonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Mathematics for Python',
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('1️. Numbers and Types'),
              _buildParagraph(
                'Integers, floats, and complex numbers are essential for calculations in Python.',
              ),
              _buildCodeExample(
                'x = 5  # integer\n'
                'y = 3.14  # float\n'
                'z = 2 + 3j  # complex',
              ),

              _buildSectionTitle('2️. Arithmetic & Algebra'),
              _buildParagraph(
                'Basic operations, powers, roots, and simple algebraic expressions.',
              ),
              _buildCodeExample('a = 10\nb = 3\nsum = a + b\npower = a ** b'),

              _buildSectionTitle('3️. Fractions & Decimals'),
              _buildParagraph(
                'Python handles fractions using the fractions module and decimals for high precision.',
              ),
              _buildCodeExample(
                'from fractions import Fraction\n'
                'x = Fraction(1, 3)\n'
                'from decimal import Decimal\n'
                'y = Decimal("0.3333")',
              ),

              _buildSectionTitle('4️. Percentages & Ratios'),
              _buildParagraph(
                'Converting between percentages and fractions is common.',
              ),
              _buildCodeExample('percentage = (45 / 60) * 100\nratio = 3 / 4'),

              _buildSectionTitle('5️. Logic & Comparisons'),
              _buildParagraph(
                'Important for conditionals, loops, and logical operations.',
              ),
              _buildCodeExample(
                'x = 10\ny = 5\nprint(x > y)  # True\nprint(x == y)  # False',
              ),

              _buildSectionTitle('6️. Sequences & Lists Math'),
              _buildParagraph(
                'Summation, averages, min/max, indexing, and slicing are essential for Python data operations.',
              ),
              _buildCodeExample(
                'numbers = [1,2,3,4,5]\ntotal = sum(numbers)\naverage = total / len(numbers)',
              ),

              _buildSectionTitle('7️. Loops & Iterations'),
              _buildParagraph(
                'Loops often require cumulative sums, factorials, or repeated calculations.',
              ),
              _buildCodeExample(
                'factorial = 1\nfor i in range(1, 6):\n  factorial *= i\nprint(factorial)  # 120',
              ),

              _buildSectionTitle('8️. Functions & Math Module'),
              _buildParagraph(
                'Python functions allow encapsulation. The math module provides advanced operations.',
              ),
              _buildCodeExample(
                'import math\nmath.sqrt(16)  # 4.0\nmath.sin(math.pi/2)  # 1.0\nmath.log(10)',
              ),

              _buildSectionTitle('9️. Probability & Statistics'),
              _buildParagraph(
                'Random numbers, mean, median, mode, variance, and standard deviation are widely used.',
              ),
              _buildCodeExample(
                'import statistics\n'
                'data = [1,2,3,4,5]\nmean = statistics.mean(data)\n'
                'import random\nrand_val = random.randint(1,10)',
              ),

              _buildSectionTitle('10. Matrices & Linear Algebra'),
              _buildParagraph(
                'NumPy library uses matrices and vectors heavily. Operations include addition, multiplication, transpose.',
              ),
              _buildCodeExample(
                'import numpy as np\n'
                'A = np.array([[1,2],[3,4]])\nB = np.array([[5,6],[7,8]])\nC = A + B\nD = np.dot(A,B)',
              ),

              SizedBox(height: 30), // extra bottom padding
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

  Widget _buildCodeExample(String code) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.deepPurple[50],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(2, 2)),
        ],
      ),
      child: Text(
        code,
        style: const TextStyle(
          fontFamily: 'Courier',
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
