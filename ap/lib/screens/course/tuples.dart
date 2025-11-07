import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> tuplesSlides = [
  {
    "title": "Introduction to Tuples",
    "points": [
      "Tuples are ordered, immutable collections in Python.",
      "They store multiple items in a single variable.",
      "Defined using parentheses ( ) instead of [ ].",
      "They can hold mixed data types like int, str, float.",
    ],
    "code": "fruits = (\"apple\", \"banana\", \"cherry\")\nprint(fruits)",
  },
  {
    "title": "Key Features of Tuples",
    "points": [
      "Tuples maintain the order of elements.",
      "Immutable: once created, items cannot be changed.",
      "Support duplicate values.",
      "Efficient in memory and performance compared to lists.",
    ],
  },
  {
    "title": "Tuple Indexing and Slicing",
    "points": [
      "Access items with index (starting from 0).",
      "Negative indexing starts from the end (-1 is last item).",
      "Slicing extracts sub-tuples using [start:end].",
      "Step value [::step] allows skipping items.",
    ],
    "code":
        "numbers = (10, 20, 30, 40, 50)\nprint(numbers[0])\nprint(numbers[-1])\nprint(numbers[1:4])",
  },
  {
    "title": "Tuple Packing and Unpacking",
    "points": [
      "Packing: assign multiple values into one tuple.",
      "Unpacking: extract values into separate variables.",
      "Useful for returning multiple values from functions.",
      "Can use * to collect remaining values during unpacking.",
    ],
    "code":
        "# Packing\nperson = (\"John\", 25, \"Developer\")\n\n# Unpacking\nname, age, job = person\nprint(f'Name: {name}, Age: {age}, Job: {job}')\n\n# Unpacking with *\nfirst, *rest = (10, 20, 30, 40)\nprint(first) # 10\nprint(rest)  # [20, 30, 40]",
  },
  {
    "title": "Nested Tuples",
    "points": [
      "Tuples can contain other tuples as elements.",
      "Access nested elements with multiple indexes.",
      "Useful for storing structured or tabular data.",
      "Immutable nature makes them reliable containers.",
    ],
    "code": "matrix = ((1, 2), (3, 4), (5, 6))\nprint(matrix[0][1])",
  },
  {
    "title": "Tuple Operations",
    "points": [
      "Use + to concatenate tuples.",
      "Use * to repeat tuples multiple times.",
      "in keyword checks if an item exists.",
      "len() returns the number of elements.",
    ],
    "code":
        "a = (1, 2)\nb = (3, 4)\nprint(a + b)\nprint(a * 2)\nprint(3 in b)\nprint(len(a))",
  },
  {
    "title": "Advantages of Tuples",
    "points": [
      "Faster than lists due to immutability.",
      "Safer for storing data that should not change.",
      "Hashable: tuples can be used as dictionary keys.",
      "Better choice for fixed collections of items.",
    ],
  },
  {
    "title": "Tuple vs List",
    "points": [
      "Lists are mutable; tuples are immutable.",
      "Tuples use ( ), lists use [ ].",
      "Tuples are memory-efficient, lists more flexible.",
      "Choose tuple when data should stay constant.",
    ],
    "code":
        "my_list = [1, 2, 3]\nmy_tuple = (1, 2, 3)\nprint(type(my_list))\nprint(type(my_tuple))",
  },
  {
    "title": "Applications of Tuples",
    "points": [
      "Storing fixed sets of items like coordinates.",
      "Returning multiple values from functions.",
      "Used as dictionary keys (since they are hashable).",
      "Helpful in representing records like database rows.",
      "Protecting data from accidental modification.",
    ],
    "code":
        "# Using a tuple as a dictionary key\ncapitals = {('USA', 'Washington D.C.'): 'North America'}\nprint(capitals)",
  },
  {
    "title": "Conclusion on Tuples",
    "points": [
      "Tuples are simple, lightweight, and efficient.",
      "Best for data that should not be modified.",
      "They complement lists by offering immutability.",
      "Mastery of tuples strengthens Python skills.",
    ],
  },
];

class TuplesPage extends StatelessWidget {
  const TuplesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: tuplesSlides);
  }
}
