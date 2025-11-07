import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> dictSlides = [
  {
    "title": "Introduction to Dictionaries",
    "points": [
      "Dictionaries store data in key-value pairs, like a real-world dictionary or a phone book.",
      "They are defined using curly braces { }.",
      "Keys must be unique and immutable (str, int, tuple).",
      "Values can be any data type and may repeat.",
      "They are optimized for retrieving a value when you know the key.",
    ],
    "code":
        "my_dict = {\"name\": \"Alice\", \"age\": 25, \"city\": \"Paris\"}\nprint(my_dict)",
  },
  {
    "title": "Key Features of Dictionaries",
    "points": [
      "Ordered: As of Python 3.7+, dictionaries remember the order of insertion.",
      "Mutable: values can be updated anytime.",
      "Efficient lookups using keys.",
      "No duplicate keys are allowed.",
      "Dynamic: They can grow and shrink in size as needed.",
    ],
  },
  {
    "title": "Creating Dictionaries",
    "points": [
      "Define with { } and key:value pairs.",
      "Use dict() constructor with pairs.",
      "Keys must be immutable (string, int, tuple).",
      "Values can be any data type.",
    ],
    "code":
        "dict1 = {\"brand\": \"Toyota\", \"year\": 2022}\ndict2 = dict(name=\"Bob\", age=30)",
  },
  {
    "title": "Accessing Dictionary Items",
    "points": [
      "Use square brackets with key to access value.",
      "Using square brackets `[]` with a non-existent key will cause a `KeyError`.",
      "Use the `get()` method for safe access. It returns `None` or a default value if the key is not found.",
    ],
    "code":
        "person = {\"name\": \"John\", \"age\": 28}\n\n# Accessing with []\nprint(person[\"name\"])\n\n# Safe access with .get()\nprint(person.get(\"city\")) # Output: None\nprint(person.get(\"city\", \"Unknown\")) # Output: Unknown",
  },
  {
    "title": "Adding and Updating Items",
    "points": [
      "Assign a value to a new key to add an item.",
      "Reassign existing key to update value.",
      "update() method can add multiple items.",
      "New keys are automatically created.",
    ],
    "code":
        "person = {\"name\": \"John\"}\n\n# Add a new item\nperson[\"age\"] = 25\nprint(person)\n\n# Update an existing item\nperson[\"age\"] = 26\nprint(person)\n\n# Add multiple items\nperson.update({\"city\": \"London\", \"is_student\": True})\nprint(person)",
  },
  {
    "title": "Removing Items",
    "points": [
      "pop(key) removes an item and returns its value.",
      "popitem() removes the last inserted pair (in modern Python).",
      "`del` keyword deletes a key-value pair by key.",
      "`clear()` method removes all items from the dictionary.",
    ],
    "code":
        "person = {\"name\": \"John\", \"age\": 28}\nperson.pop(\"age\")\nperson.clear()",
  },
  {
    "title": "Dictionary Methods - Keys and Values",
    "points": [
      "keys() returns all dictionary keys.",
      "values() returns all dictionary values.",
      "items() returns all key-value pairs as tuples.",
      "len() gives number of items.",
    ],
    "code":
        "person = {\"name\": \"John\", \"age\": 28}\n\nprint(list(person.keys()))   # ['name', 'age']\nprint(list(person.values())) # ['John', 28]\nprint(list(person.items()))  # [('name', 'John'), ('age', 28)]",
  },
  {
    "title": "Dictionary Copying",
    "points": [
      "copy() creates a shallow copy.",
      "Assignment (=) only creates a reference, not a new dictionary.",
      "Changes to a shallow copy can affect nested objects in the original.",
      "Use `copy.deepcopy()` for a fully independent copy of nested dictionaries.",
    ],
    "code":
        "import copy\n\noriginal = {'user': 'John', 'data': [1, 2]}\nshallow_copy = original.copy()\ndeep_copy = copy.deepcopy(original)\n\n# Modifying the copy affects the original in shallow copy\nshallow_copy['data'].append(3)\nprint('Original after shallow:', original) # Original is changed\n\n# Deep copy is fully independent\ndeep_copy['data'].append(4)\nprint('Original after deep:', original) # Original is not changed",
  },
  {
    "title": "Nested Dictionaries",
    "points": [
      "Dictionaries can hold other dictionaries as values.",
      "Useful for structured, hierarchical data.",
      "Access nested values with multiple keys.",
      "Flexible for representing real-world data.",
    ],
    "code":
        "users = {\n  \"user1\": {\"name\": \"Anna\", \"age\": 5},\n  \"user2\": {\"name\": \"Tom\", \"age\": 8}\n}\n\n# Accessing nested data\nprint(users[\"user1\"][\"name\"]) # Output: Anna",
  },
  {
    "title": "Dictionary Comprehension",
    "points": [
      "Compact way to create dictionaries.",
      "Uses loop and condition inside { }.",
      "Powerful for transformations and filtering.",
      "Faster and cleaner than traditional methods.",
    ],
    "code":
        "# Create a dictionary of numbers and their squares\nsquares = {x: x*x for x in range(1, 6)}\n# {1: 1, 2: 4, 3: 9, 4: 16, 5: 25}\nprint(squares)",
  },
  {
    "title": "Other Useful Methods",
    "points": [
      "setdefault() returns value if key exists, else sets default.",
      "fromkeys() creates dictionary with given keys and default values.",
      "update() merges one dictionary into another.",
      "all() and any() can test dictionary keys.",
    ],
    "code":
        "keys = [\"a\", \"b\", \"c\"]\nnew_dict = dict.fromkeys(keys, 0)\nprint(new_dict)",
  },
  {
    "title": "Applications of Dictionaries",
    "points": [
      "Storing structured data (e.g., JSON objects).",
      "Fast lookups and mapping relationships.",
      "Counting items using keys as counters.",
      "Database-like operations in memory.",
      "Configuring settings in applications.",
    ],
    "code":
        "# Counting frequency of items in a list\nwords = ['apple', 'ball', 'apple', 'cat', 'ball', 'apple']\ncounts = {}\nfor word in words:\n\tcounts[word] = counts.get(word, 0) + 1\nprint(counts) # {'apple': 3, 'ball': 2, 'cat': 1}",
  },
  {
    "title": "Dictionaries vs Lists vs Tuples",
    "points": [
      "List: ordered, indexed, allows duplicates.",
      "Tuple: ordered, immutable, allows duplicates.",
      "Dictionary: unordered, key-value pairs, unique keys.",
      "Choose dictionary for fast mapping and retrieval.",
    ],
  },
  {
    "title": "Conclusion on Dictionaries",
    "points": [
      "Dictionaries are powerful for key-value storage.",
      "Provide fast lookups and flexible data handling.",
      "Support many methods for modification and access.",
      "Essential for working with JSON, APIs, and structured data.",
    ],
  },
];

class DictionariesPage extends StatelessWidget {
  const DictionariesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: dictSlides);
  }
}
