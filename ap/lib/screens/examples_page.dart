import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ap/screens/practice.dart';

class PracticeScreen extends StatelessWidget {
  PracticeScreen({super.key});

  final List<Map<String, String>> practiceLogics = [
    {
      "title": "Even or Odd",
      "subtitle": "Number classification",
      "description": "Check if a number is divisible by 2.",
    },
    {
      "title": "Prime Number",
      "subtitle": "Divisibility check",
      "description": "Check if a number has only two divisors.",
    },
    {
      "title": "Factorial",
      "subtitle": "Product of numbers",
      "description": "Find factorial using loops or recursion.",
    },
    {
      "title": "Fibonacci",
      "subtitle": "Famous sequence",
      "description": "Generate numbers where each is sum of previous two.",
    },
    {
      "title": "Palindrome",
      "subtitle": "Reverse comparison",
      "description": "Check if a string or number reads the same both ways.",
    },
    {
      "title": "Armstrong",
      "subtitle": "Digit power sum",
      "description": "Check if sum of digits^count equals the number.",
    },
    {
      "title": "Reverse String",
      "subtitle": "Flip characters",
      "description": "Reverse the order of characters in a string.",
    },
    {
      "title": "Reverse Number",
      "subtitle": "Flip digits",
      "description": "Reverse the digits of a number.",
    },
    {
      "title": "Sum of Digits",
      "subtitle": "Digit addition",
      "description": "Add all digits of a number.",
    },
    {
      "title": "Largest Number",
      "subtitle": "Find maximum",
      "description": "Find the largest number in a list.",
    },
    {
      "title": "Smallest Number",
      "subtitle": "Find minimum",
      "description": "Find the smallest number in a list.",
    },
    {
      "title": "Swap Numbers",
      "subtitle": "Value exchange",
      "description": "Swap values of two variables.",
    },
    {
      "title": "LCM & GCD",
      "subtitle": "Math fundamentals",
      "description": "Find least common multiple and greatest divisor.",
    },
    {
      "title": "Leap Year",
      "subtitle": "Calendar check",
      "description": "Check if a year is a leap year.",
    },
    {
      "title": "Count Vowels",
      "subtitle": "String analysis",
      "description": "Count vowels in a string.",
    },
    {
      "title": "Factor Finder",
      "subtitle": "Divisor listing",
      "description": "List all divisors of a number.",
    },
    {
      "title": "Power of Number",
      "subtitle": "Exponentiation",
      "description": "Compute number raised to a power.",
    },
    {
      "title": "Strong Number",
      "subtitle": "Digit factorial sum",
      "description": "Check if digits' factorial sum equals the number.",
    },
    {
      "title": "Perfect Number",
      "subtitle": "Divisor sum",
      "description": "Check if sum of divisors equals the number.",
    },
    {
      "title": "Pattern Star",
      "subtitle": "Print shapes",
      "description": "Print star patterns using loops.",
    },
    {
      "title": "Number Pyramid",
      "subtitle": "Numeric patterns",
      "description": "Print pyramid-shaped number patterns.",
    },
    {
      "title": "Matrix Add",
      "subtitle": "2D operations",
      "description": "Add two matrices element by element.",
    },
    {
      "title": "Matrix Transpose",
      "subtitle": "Row-column swap",
      "description": "Swap rows and columns of a matrix.",
    },
    {
      "title": "Sort List",
      "subtitle": "Order elements",
      "description": "Arrange list in ascending or descending order.",
    },
    {
      "title": "Search List",
      "subtitle": "Element lookup",
      "description": "Search an element in a list.",
    },
  ];

  final List<Widget> pythonPracticePages = [
    P1(),
    P2(),
    P3(),
    P4(),
    P5(),
    P6(),
    P7(),
    P8(),
    P9(),
    P10(),
    P11(),
    P12(),
    P13(),
    P14(),
    P15(),
    P16(),
    P17(),
    P18(),
    P19(),
    P20(),
    P21(),
    P22(),
    P23(),
    P24(),
    P25(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   title: Text(
      //     'Examples',
      //     style: TextStyle(
      //       fontWeight: FontWeight.w500,
      //       fontSize: 20,
      //       color: Colors.black87,
      //     ),
      //   ),
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Align(
                      alignment: Alignment.topCenter,
                      child: SvgPicture.asset(
                        'assets/images/practice.svg',
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 20),

                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        width: double.infinity,
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: practiceLogics.length,
                              itemBuilder: (context, index) {
                                final topic = practiceLogics[index];
                                return Container(
                                  width: 400,
                                  padding: EdgeInsets.all(20),
                                  margin: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        spreadRadius: 2,
                                        blurRadius: 2,
                                        color: const Color.fromARGB(
                                          22,
                                          69,
                                          69,
                                          69,
                                        ),
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                    color: Colors.white,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        topic['title']!,
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 16),
                                      Text(
                                        topic['subtitle']!,
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        topic['description']!,
                                        style: TextStyle(fontSize: 16),
                                      ),

                                      SizedBox(height: 20),

                                      SizedBox(
                                        width: 109,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    pythonPracticePages[index],
                                              ),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            elevation: 0,
                                            backgroundColor:
                                                const Color.fromARGB(
                                                  8,
                                                  0,
                                                  0,
                                                  0,
                                                ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Text(
                                                "Open",
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      Colors.deepPurpleAccent,
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Icon(
                                                Icons
                                                    .play_circle_outline_rounded,
                                                color: Colors.deepPurple,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
