import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> listSlides = [
  {
    "title": "Introduction to Lists",
    "points": [
      "Lists are ordered, mutable collections in Python.",
      "They can store multiple items in a single variable.",
      "Lists allow mixed data types (int, str, float, etc.).",
      "Defined using square brackets [ ].",
    ],
    "code": "fruits = [\"apple\", \"banana\", \"cherry\"]\nprint(fruits)",
  },
  {
    "title": "List Indexing and Slicing",
    "points": [
      "Indexing starts at 0 in Python lists.",
      "Negative indexing starts from the end (-1 is last item).",
      "Slicing extracts parts of a list [start:end].",
      "Step value allows skipping elements [::step].",
    ],
    "code":
        "numbers = [10, 20, 30, 40, 50]\nprint(numbers[0])   # First element\nprint(numbers[-1])  # Last element\nprint(numbers[1:4]) # Slice",
  },
  {
    "title": "Modifying Lists",
    "points": [
      "Lists are mutable — values can be changed.",
      "You can replace an element using its index.",
      "append() adds items to the end.",
      "insert() adds items at a specific position.",
    ],
    "code":
        "fruits = [\"apple\", \"banana\"]\nfruits.append(\"cherry\")\nfruits.insert(1, \"orange\")\nprint(fruits)",
  },
  {
    "title": "Removing Elements",
    "points": [
      "remove() deletes a specific value.",
      "pop() removes by index (last item by default).",
      "del keyword deletes by index or full list.",
      "clear() empties the entire list.",
    ],
    "code":
        "fruits = [\"apple\", \"banana\", \"cherry\"]\nfruits.remove(\"banana\")\nfruits.pop()\nprint(fruits)",
  },
  {
    "title": "List Operations",
    "points": [
      "Use + to concatenate lists.",
      "Use * to repeat lists multiple times.",
      "in keyword checks if an item exists.",
      "len() gives the number of items.",
    ],
    "code":
        "a = [1, 2]\nb = [3, 4]\nprint(a + b)\nprint(a * 3)\nprint(3 in b)\nprint(len(a))",
  },
  {
    "title": "Iterating Through Lists",
    "points": [
      "for loops help iterate over list items.",
      "while loops can also be used with indices.",
      "List comprehensions provide concise looping.",
      "Useful for filtering and transformations.",
    ],
    "code":
        "fruits = [\"apple\", \"banana\", \"cherry\"]\nfor f in fruits:\n\tprint(f)\nsquares = [x*x for x in range(5)]\nprint(squares)",
  },
  {
    "title": "Useful List Methods",
    "points": [
      "sort(): arranges items in ascending order (in-place).",
      "sorted(): returns a new sorted list, leaving the original unchanged.",
      "reverse() reverses the order of items.",
      "index() finds the first occurrence of a value.",
      "count() counts occurrences of a value.",
    ],
    "code":
        "nums = [5, 2, 9, 1]\nnums.sort() # Sorts the list in-place\nprint(nums) # [1, 2, 5, 9]\n\nnew_sorted_list = sorted([5, 2, 9, 1], reverse=True)\nprint(new_sorted_list) # [9, 5, 2, 1]",
  },
  {
    "title": "Nested Lists",
    "points": [
      "Lists can contain other lists as elements.",
      "Access nested lists with multiple indexes.",
      "Useful for representing matrices or tables.",
      "Loops can be nested to traverse them.",
    ],
    "code":
        "matrix = [[1, 2], [3, 4], [5, 6]]\nprint(matrix[0][1])\nfor row in matrix:\n\tprint(row)",
  },
  {
    "title": "Copying Lists",
    "points": [
      "Direct assignment links lists, not copies.",
      "copy() creates a shallow copy.",
      "list() function can also copy.",
      "deepcopy() from copy module handles nested lists.",
    ],
    "code":
        "import copy\nnums = [1, 2, [3, 4]]\nshallow = nums.copy()\ndeep = copy.deepcopy(nums)",
  },
  {
    "title": "Applications of Lists",
    "points": [
      "Used to store collections like user data.",
      "Helpful in data science and AI for datasets.",
      "Common in loops, condition checks, and algorithms.",
      "Building simple data structures like stacks and queues.",
      "Essential for real-world Python coding.",
    ],
    "code":
        "# Simple To-Do list application\ntasks = []\ntasks.append('Buy groceries')\ntasks.append('Pay bills')\nprint(tasks)\ntasks.remove('Pay bills')\nprint(f'Remaining tasks: {len(tasks)}')",
  },
  {
    "title": "Conclusion on Lists",
    "points": [
      "Lists are versatile and widely used in Python.",
      "They support indexing, slicing, and modifications.",
      "Mastering list methods improves efficiency.",
      "Practice with real examples for confidence.",
    ],
  },
];

class ListsPage extends StatelessWidget {
  const ListsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: listSlides);
  }
}
