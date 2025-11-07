import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> typeCastSlides = [
  {
    "title": "Introduction to Typecasting",
    "points": [
      "Typecasting (or type conversion) is the process of converting a variable from one data type to another.",
      "It's necessary when you need to perform operations between incompatible types.",
      "Python supports implicit and explicit typecasting.",
      "Commonly used with numbers, strings, and collections.",
      "This ensures your program behaves as expected and avoids `TypeError` exceptions.",
    ],
  },
  {
    "title": "Implicit Typecasting (Type Promotion)",
    "points": [
      "Also called type promotion or type coercion.",
      "Python automatically converts smaller type to larger.",
      "For example, an `int` is promoted to a `float` when mixed in an expression.",
      "This prevents loss of data during calculations and avoids a `TypeError`.",
    ],
    "code":
        "a = 5      # int\nb = 2.5    # float\nresult = a + b # Python promotes 'a' to float\n\n# The result is a float to preserve the decimal part\nprint(f'Result: {result}')\nprint(f'Type of result: {type(result)}')",
  },
  {
    "title": "Explicit Typecasting (Manual Conversion)",
    "points": [
      "Done by using built-in functions like int(), float(), str().",
      "Developer controls when and how type conversion happens.",
      "Used when automatic casting is not enough.",
      "Can raise a `ValueError` if the conversion is not possible (e.g., `int('hello')`).",
    ],
    "code": "x = \"100\"\ny = int(x) + 20\nprint(y)",
  },
  {
    "title": "Converting to int",
    "points": [
      "`int()`: converts a float or a compatible string into an integer.",
      "Decimal part of float is truncated, not rounded.",
      "String must contain a valid integer representation.",
      "Can also convert from other bases (e.g., binary, hexadecimal).",
    ],
    "code":
        "print(f'From float: {int(10.9)}')   # 10 (truncated)\nprint(f'From string: {int(\"25\")}')  # 25\nprint(f'From binary string: {int(\"101\", 2)}') # 5",
  },
  {
    "title": "Converting to float",
    "points": [
      "float(): converts int or string into float.",
      "Adds decimal point if int is converted.",
      "String must represent valid float number.",
      "Used when decimal precision is needed in calculations.",
      "Can handle strings in scientific notation (e.g., '1.5e2').",
    ],
    "code":
        "print(f'From int: {float(5)}')     # 5.0\nprint(f'From string: {float(\"3.14\")}')\nprint(f'From scientific notation: {float(\"1.5e2\")}') # 150.0",
  },
  {
    "title": "Converting to str",
    "points": [
      "str(): converts int, float, or other objects to string.",
      "Essential for concatenating numbers with strings using the `+` operator.",
      "Implicitly used by f-strings and the `print()` function.",
      "Useful for creating log messages or formatted text.",
    ],
    "code": "age = 25\nmsg = \"I am \" + str(age) + \" years old\"\nprint(msg)",
  },
  {
    "title": "Converting to bool",
    "points": [
      "bool(): converts values into True or False.",
      "0, 0.0, empty string, None, and empty collections → False.",
      "Non-zero numbers, non-empty strings, objects → True.",
      "Implicitly used in `if` and `while` statements to evaluate conditions.",
    ],
    "code":
        "print(f'bool(0) is {bool(0)}')       # False\nprint(f'bool(\"hello\") is {bool(\"hello\")}') # True\n\nif 'some_string':\n    print('Non-empty strings are True in conditions!')",
  },
  {
    "title": "Converting to list, tuple, set",
    "points": [
      "list(): converts string, tuple, or set to list.",
      "tuple(): converts list, string, or set to tuple.",
      "set(): converts list, tuple, or string to set.",
      "`set()` is a common way to get unique elements from a list.",
      "Useful for data structure transformations and manipulation.",
    ],
    "code":
        "my_list = [1, 2, 2, 3]\nmy_set = set(my_list) # Removes duplicates\nprint(f'Original list: {my_list}')\nprint(f'Converted to set: {my_set}')\n\nmy_string = \"hello\"\nprint(f'String to list: {list(my_string)}')",
  },
  {
    "title": "Typecasting in Collections",
    "points": [
      "dict(): creates dictionary from list of key-value pairs.",
      "list(my_dict): creates a list of the dictionary's keys.",
      "These conversions are important for flexible data manipulation.",
      "Important for flexible data manipulation.",
    ],
    "code": "pairs = [(\"a\",1),(\"b\",2)]\nprint(dict(pairs))",
  },
  {
    "title": "Errors in Typecasting",
    "points": [
      "Not all conversions are possible.",
      "A `ValueError` is raised when a value is inappropriate (e.g., `int('abc')`).",
      "A `TypeError` is raised for incompatible types (e.g., `int(['a'])`).",
      "Safe coding requires handling errors properly.",
    ],
    "code":
        "try:\n\tprint(int(\"abc\"))\nexcept ValueError:\n\tprint(\"Conversion failed\")",
  },
  {
    "title": "Applications of Typecasting",
    "points": [
      "Handling user input: `input()` returns a string, which often needs to be cast to `int` or `float`.",
      "Data cleaning: Converting data read from files or APIs to the correct types.",
      "Algorithm implementation: Changing data structures (e.g., list to set for uniqueness).",
      "Ensuring correct arithmetic operations between integers and floats.",
    ],
  },
  {
    "title": "Conclusion on Typecasting",
    "points": [
      "Python supports both implicit and explicit conversions.",
      "Typecasting makes programs flexible and powerful.",
      "Errors must be handled during invalid conversions.",
      "Mastering typecasting ensures clean, reliable code.",
    ],
  },
];

class TypeCastingPage extends StatelessWidget {
  const TypeCastingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: typeCastSlides);
  }
}
