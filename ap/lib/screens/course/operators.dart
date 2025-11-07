import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> operatorSlides = [
  {
    "title": "Introduction to Operators in Python",
    "points": [
      "Operators are special symbols that perform operations on values (operands).",
      "Think of them as the 'verbs' of programming that tell Python what to do.",
      "They help in arithmetic, logic, comparisons, and data manipulation.",
      "Python supports many categories of operators.",
      "We’ll cover each type step by step with examples.",
    ],
  },
  {
    "title": "Arithmetic Operators",
    "points": [
      "Used for basic mathematical calculations.",
      "Addition (+), Subtraction (-), Multiplication (*).",
      "Division (/), Floor Division (//), Modulus (%).",
      "Exponent (** for powers like squares and cubes).",
    ],
    "code":
        "a = 10\nb = 3\n\nprint(f'Sum: {a + b}')          # 13\nprint(f'Floor Division: {a // b}') # 3 (discards remainder)\nprint(f'Modulus: {a % b}')      # 1 (returns remainder)\nprint(f'Exponent: {a ** b}')    # 1000 (10 to the power of 3)",
  },
  {
    "title": "Assignment Operators",
    "points": [
      "Used to assign and update variable values.",
      "Basic assignment: =.",
      "Shorthand: +=, -=, *=, /=, //=, %=, **=.",
      "These operators make updating values concise.",
    ],
    "code":
        "x = 5\nx += 3   # equivalent to x = x + 3\nx *= 2   # equivalent to x = x * 2\nprint(x) # Output: 16",
  },
  {
    "title": "Comparison Operators",
    "points": [
      "Used to compare values and return True/False.",
      "Equal (==), Not Equal (!=).",
      "Greater (>), Less (<), Greater or Equal (>=), Less or Equal (<=).",
      "Helpful in conditions and decision-making.",
    ],
    "code":
        "a, b = 7, 10\n\nprint(a == b)  # False\nprint(a != b)  # True\nprint(a < b)   # True\nprint(a >= b)  # False",
  },
  {
    "title": "Logical Operators",
    "points": [
      "Used for combining conditional statements.",
      "and → True if both conditions are True.",
      "or → True if at least one condition is True.",
      "not → Reverses the result (True becomes False).",
    ],
    "code":
        "x, y = 5, 8\n\nprint(x > 3 and y > 6)  # True, because both are true\nprint(x > 10 or y > 6)   # True, because one is true\nprint(not(x > 3))       # False, because the condition is true",
  },
  {
    "title": "Bitwise Operators",
    "points": [
      "Work on the individual bits (0s and 1s) of numbers.",
      "AND (&), OR (|), XOR (^), NOT (~).",
      "Left Shift (<<) and Right Shift (>>).",
      "Useful for performance optimization and low-level hardware interaction.",
    ],
    "code":
        "a = 6  # Binary: 110\nb = 3  # Binary: 011\n\nprint(a & b) # 2 (Binary: 010)\nprint(a | b) # 7 (Binary: 111)\nprint(a << 1) # 12 (Binary: 1100 - shifts bits left)",
  },
  {
    "title": "Identity Operators",
    "points": [
      "Used to check if two variables refer to the same object.",
      "is → True if both refer to the same object.",
      "is not → True if they are different objects.",
      "Different from == which checks value equality only.",
    ],
    "code":
        "x = [1, 2, 3]\ny = x          # y points to the same object as x\nz = [1, 2, 3]  # z is a new object with the same content\n\nprint(x is y)    # True - Same object in memory\nprint(x is z)    # False - Different objects\nprint(x == z)    # True - Content is the same",
  },
  {
    "title": "Membership Operators",
    "points": [
      "Check if a value exists inside a sequence (list, string, tuple).",
      "in → True if value is found.",
      "not in → True if value is not present.",
      "Helpful for searching elements in collections.",
    ],
    "code":
        "fruits = [\"apple\", \"banana\", \"cherry\"]\nprint(\"apple\" in fruits)\nprint(\"mango\" not in fruits)",
  },
  {
    "title": "Operator Precedence",
    "points": [
      "Defines the priority of operators in an expression.",
      "Higher precedence operators are executed first.",
      "Example: Multiplication (*) runs before Addition (+).",
      "Use parentheses () to control order clearly.",
    ],
    "code":
        "# Precedence: * is higher than +\nresult = 10 + 3 * 2\nprint(result) # 16\n\n# Parentheses override precedence\nresult = (10 + 3) * 2\nprint(result) # 26",
  },
  {
    "title": "Operator Associativity",
    "points": [
      "Defines the direction of evaluation when precedence is the same.",
      "Most operators are left-to-right associative.",
      "Exponent (**) is right-to-left associative.",
      "Parentheses override associativity.",
    ],
    "code":
        "# Left-to-right: (5 - 2) + 1\nprint(5 - 2 + 1) # Output: 4\n\n# Right-to-left: 2 ** (3 ** 2) -> 2 ** 9\nprint(2 ** 3 ** 2) # Output: 512",
  },
  {
    "title": "Special Operators",
    "points": [
      "Python also supports some unique operator behaviors.",
      "Chained comparisons: 5 < x < 10 (checks range in one step).",
      "Augmented assignment operators save time and space.",
      "Custom operators can be defined with operator overloading.",
    ],
    "code": "x = 7\nprint(5 < x < 10)   # True",
  },
  {
    "title": "Conclusion and Practice",
    "points": [
      "Operators make Python powerful and expressive.",
      "You learned arithmetic, assignment, comparison, logical, and more.",
      "Also covered precedence, associativity, and special cases.",
      "Practice by building small programs like calculators or grading systems.",
    ],
  },
];

class OperatorsPage extends StatelessWidget {
  const OperatorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: operatorSlides);
  }
}
