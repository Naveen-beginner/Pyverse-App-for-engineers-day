import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> setsSlides = [
  {
    "title": "Introduction to Sets",
    "points": [
      "Sets are an unordered collection of unique items.",
      "Think of it like a collection of trading cards; you can't have two identical cards.",
      "They are defined using curly braces { } or set().",
      "Automatically remove duplicate values.",
      "Excellent for membership testing and mathematical set operations like union and intersection.",
    ],
    "code": "my_set = {1, 2, 3, 3, 4}\nprint(my_set)  # Output: {1, 2, 3, 4}",
  },
  {
    "title": "Key Features of Sets",
    "points": [
      "Unordered: Items do not have a fixed order or position.",
      "Unindexed: items cannot be accessed by index.",
      "Mutable: we can add or remove elements.",
      "Contain only immutable data types like int, str, tuple.",
    ],
  },
  {
    "title": "Creating Sets",
    "points": [
      "Use { } to define a set directly.",
      "Use set() constructor to create from list/tuple.",
      "To create an empty set, you must use `set()`, not `{}`.",
      "Using `{}` creates an empty dictionary, not an empty set.",
    ],
    "code":
        "set1 = {\"apple\", \"banana\", \"cherry\"}\nset2 = set([1, 2, 3, 2]) # from a list\nempty_set = set()\n\nprint(set2) # Output: {1, 2, 3}",
  },
  {
    "title": "Adding and Removing Items",
    "points": [
      "Use add() to insert a new item.",
      "Use update() to add multiple items.",
      "remove() deletes an item (error if not found).",
      "discard() deletes an item without error.",
      "pop() removes a random element.",
    ],
    "code":
        "fruits = {\"apple\", \"banana\"}\nfruits.add(\"cherry\") # adds one item\nfruits.update([\"mango\", \"grape\"]) # adds multiple items\nfruits.discard(\"banana\") # safely removes an item\n\nprint(fruits)",
  },
  {
    "title": "Set Operations",
    "points": [
      "Union (`|`): Combines two sets, returning all unique items from both.",
      "Intersection (`&`): Returns items that are common to both sets.",
      "Difference (`-`): Returns items that are in the first set but not in the second.",
      "Symmetric Difference (`^`): Returns items that are in either set, but not both.",
    ],
    "code":
        "a = {1, 2, 3}\nb = {3, 4, 5}\n\nprint(a | b)  # Union: {1, 2, 3, 4, 5}\nprint(a & b)  # Intersection: {3}\nprint(a - b)  # Difference: {1, 2}\nprint(a ^ b)  # Symmetric Difference: {1, 2, 4, 5}",
  },
  {
    "title": "Set Membership and Iteration",
    "points": [
      "Use in keyword to check if an item exists.",
      "Use not in to check absence.",
      "Loop through set using for loop.",
      "Order may change during iteration.",
    ],
    "code":
        "nums = {1, 2, 3, 4}\n\nprint(3 in nums) # Output: True\n\nfor n in nums:\n  print(n)",
  },
  {
    "title": "Frozen Sets",
    "points": [
      "frozenset is an immutable version of a set.",
      "Created using frozenset(iterable).",
      "Cannot add or remove items after creation.",
      "Useful as dictionary keys or elements in another set.",
    ],
    "code":
        "f_set = frozenset([1, 2, 3])\n# f_set.add(4) # This would cause an error\n\n# Can be used as a dictionary key\ndata = {f_set: 'my_frozen_set'}\nprint(data)",
  },
  {
    "title": "Applications of Sets",
    "points": [
      "Removing duplicates from lists or data.",
      "Efficient membership testing (checking if an item exists).",
      "Performing mathematical operations like union, intersection.",
      "Useful in algorithms involving distinct values.",
    ],
    "code":
        "my_list = [1, 2, 2, 3, 4, 4, 4]\nunique_list = list(set(my_list))\nprint(unique_list) # [1, 2, 3, 4]",
  },
  {
    "title": "Set vs List vs Tuple",
    "points": [
      "List: ordered, mutable, allows duplicates.",
      "Tuple: ordered, immutable, allows duplicates.",
      "Set: unordered, mutable, no duplicates.",
      "Choose set for uniqueness and fast lookups.",
    ],
  },
  {
    "title": "Conclusion on Sets",
    "points": [
      "Sets are powerful for handling unique data.",
      "Provide fast operations for membership and math logic.",
      "Frozensets add immutability when needed.",
      "Mastering sets improves data handling skills in Python.",
    ],
  },
];

class SetsPage extends StatelessWidget {
  const SetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: setsSlides);
  }
}
