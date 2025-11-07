import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> stringsSlides = [
  {
    "title": "Introduction to Strings",
    "points": [
      "Strings are sequences of characters used to represent text.",
      "They are an iterable data type, meaning you can loop through them.",
      "Defined using single, double, or triple quotes.",
      "Strings are immutable (cannot be changed after creation).",
      "Widely used for handling text and data.",
    ],
    "code": "str1 = 'Hello'\nstr2 = \"World\"\nstr3 = '''Multi-line\nString'''",
  },
  {
    "title": "Accessing and Slicing Strings",
    "points": [
      "Indexing starts from 0 for first character.",
      "Negative indexing starts from -1 (last char).",
      "Slicing extracts a new substring using `[start:end:step]`.",
      "Step value can control skipping characters.",
    ],
    "code":
        "text = \"Python\"\nprint(text[0])   # P\nprint(text[-1])  # n\nprint(text[1:4]) # yth\nprint(text[::2]) # Pto",
  },
  {
    "title": "String Concatenation and Repetition",
    "points": [
      "Use + to join two or more strings.",
      "Use * to repeat a string multiple times.",
      "Concatenation creates a new string; it does not modify the originals.",
      "You must convert non-string types with `str()` before using `+`.",
      "Repetition is useful for patterns.",
    ],
    "code":
        "a = \"Hello\"\nb = \"World\"\nprint(a + \" \" + b)\nprint(\"Hi! \" * 3)",
  },
  {
    "title": "Common String Methods - 1",
    "points": [
      "upper(): converts string to uppercase.",
      "lower(): converts string to lowercase.",
      "capitalize(): capitalizes first character.",
      "These methods return a new string; they do not modify the original.",
      "title(): capitalizes each word.",
    ],
    "code":
        "text = \"python programming\"\nprint(text.upper())\nprint(text.title())",
  },
  {
    "title": "Common String Methods - 2",
    "points": [
      "strip(): removes spaces from both ends.",
      "lstrip(): removes spaces from left side.",
      "rstrip(): removes spaces from right side.",
      "replace(old, new, count): replaces a substring, with an optional count.",
    ],
    "code":
        "text = \"   hello python   \"\nprint(text.strip())\nprint(text.replace(\"python\", \"world\"))",
  },
  {
    "title": "Searching in Strings",
    "points": [
      "find(): returns index of substring, -1 if not found.",
      "index(): similar to find(), but raises error if not found.",
      "startswith(): checks if string begins with a substring.",
      "The `in` operator is a simple way to check for existence (returns True/False).",
      "endswith(): checks if string ends with a substring.",
    ],
    "code":
        "text = \"Python is fun\"\nprint(text.find(\"is\"))\nprint(text.startswith(\"Py\"))\nprint(text.endswith(\"fun\"))",
  },
  {
    "title": "Splitting and Joining Strings",
    "points": [
      "split(): splits string into list by delimiter.",
      "rsplit(): splits from the right side.",
      "splitlines(): splits string by line breaks.",
      "join(iterable): joins a list of strings into one, using the string it's called on as a separator.",
    ],
    "code":
        "text = \"apple,banana,cherry\"\nprint(text.split(\",\"))\nwords = [\"Python\", \"is\", \"fun\"]\nprint(\" \".join(words))",
  },
  {
    "title": "Checking String Properties",
    "points": [
      "isalnum(): checks if string is alphanumeric.",
      "isalpha(): checks if string has only letters.",
      "isdigit(): checks if string has only digits.",
      "islower(): checks if all characters are lowercase.",
      "isupper(): checks if all characters are uppercase.",
      "isspace(): checks if string has only spaces.",
    ],
    "code":
        "print(\"abc123\".isalnum())\nprint(\"123\".isdigit())\nprint(\"   \".isspace())",
  },
  {
    "title": "Other String Methods - 1",
    "points": [
      "count(): counts occurrences of a substring.",
      "center(): centers string with padding.",
      "zfill(): fills string with leading zeros.",
      "expandtabs(): replaces tabs with spaces.",
    ],
    "code":
        "text = \"python python\"\nprint(text.count(\"python\"))\nprint(\"42\".zfill(5))",
  },
  {
    "title": "Other String Methods - 2",
    "points": [
      "swapcase(): swaps uppercase to lowercase and vice versa.",
      "casefold(): converts string to lowercase aggressively.",
      "partition(): splits into 3 parts at first occurrence.",
      "rpartition(): splits at last occurrence.",
    ],
    "code":
        "text = \"Hello World\"\nprint(text.swapcase())\nprint(text.partition(\" \"))",
  },
  {
    "title": "Other String Methods - 3",
    "points": [
      "format(): formats string with placeholders.",
      "format_map(): similar but with dictionary mapping.",
      "encode(): encodes string into bytes.",
      "maketrans() and translate(): for complex character replacement.",
    ],
    "code":
        "text = \"My name is {name}\"\nprint(text.format(name=\"Alice\"))\ntrans = str.maketrans(\"ae\", \"12\")\nprint(\"apple\".translate(trans))",
  },
  {
    "title": "String Formatting",
    "points": [
      "f-strings (Python 3.6+) allow inline expressions.",
      "format() method replaces {} placeholders.",
      "% operator can format strings like C style.",
      "Useful for displaying dynamic data.",
    ],
    "code":
        "name = \"Bob\"\nage = 25\nprint(f\"My name is {name} and I am {age} years old.\")",
  },
  {
    "title": "Raw and Multiline Strings",
    "points": [
      "Raw strings ignore escape characters (use r prefix).",
      "Triple quotes allow multi-line strings.",
      "Useful for regex patterns and file paths.",
      "Enhances readability in long text blocks.",
    ],
    "code":
        "raw = r\"C:\\new_folder\\test.txt\"\nprint(raw)\nmsg = '''This is\nmultiline string'''\nprint(msg)",
  },
  {
    "title": "Applications of Strings",
    "points": [
      "Parsing user input from forms or command-line interfaces.",
      "Essential for text processing and analysis.",
      "Generating dynamic content in web applications.",
      "Widely used in APIs, databases, and web apps.",
    ],
    "code":
        "# Example: Simple data validation\nemail = input('Enter your email: ')\nif '@' in email and '.' in email.split('@')[1]:\n    print('Valid email format.')\nelse:\n    print('Invalid email format.')",
  },
  {
    "title": "Conclusion on Strings",
    "points": [
      "Strings are a core data type in Python.",
      "They provide rich methods for text handling.",
      "Immutable nature ensures reliability and safety.",
      "Mastering strings is key to becoming a Python pro.",
    ],
  },
];

class StringsPage extends StatelessWidget {
  const StringsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: stringsSlides);
  }
}
