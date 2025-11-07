import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> fileSlides = [
  {
    "title": "Introduction to Files in Python",
    "points": [
      "Files store data permanently on disk for reuse.",
      "Python provides built-in functions for file handling.",
      "Supports text, binary, CSV, JSON, and more file types.",
      "File handling improves data management in projects.",
    ],
  },
  {
    "title": "Opening and Closing Files",
    "points": [
      "Use open() function to access a file.",
      "Modes: 'r' (read), 'w' (write), 'a' (append), 'b' (binary).",
      "Always close files after use with close().",
      "Best practice: use 'with' statement for auto-closing.",
    ],
    "code":
        "with open('data.txt', 'r') as f:\n\tcontent = f.read()\nprint(content)",
  },
  {
    "title": "Reading Files",
    "points": [
      "read() → reads entire file as a string.",
      "readline() → reads one line at a time.",
      "readlines() → reads all lines into a list.",
      "Iterating over file object is memory-efficient.",
    ],
    "code":
        "with open('data.txt') as f:\n\tfor line in f:\n\t\tprint(line.strip())",
  },
  {
    "title": "Writing and Appending Files",
    "points": [
      "write() → writes a string to file.",
      "writelines() → writes multiple strings.",
      "Mode 'w' overwrites, 'a' appends new data.",
      "Useful for logs, reports, or saving output.",
    ],
    "code": "with open('output.txt', 'w') as f:\n\tf.write('Hello, Python!')",
  },
  {
    "title": "Working with Text Files",
    "points": [
      "Text files store human-readable data.",
      "Commonly used for notes, configs, or logs.",
      "Supports string read/write operations.",
      "Specify encoding (e.g., `encoding='utf-8'`) to prevent issues with special characters.",
    ],
    "code":
        "with open('log.txt', 'a', encoding='utf-8') as f:\n\tf.write('User logged in at 10:00 AM\\n')",
  },
  {
    "title": "Working with Binary Files",
    "points": [
      "Binary files store data in 0s and 1s format.",
      "Examples: images, audio, video, executables.",
      "Use 'rb' or 'wb' mode for binary handling.",
      "Data read as bytes, not strings.",
    ],
    "code": "with open('image.png', 'rb') as f:\n\tdata = f.read()",
  },
  {
    "title": "CSV Files in Python",
    "points": [
      "CSV (Comma-Separated Values) stores tabular data.",
      "Use csv module for reading and writing.",
      "DictReader/DictWriter works with dictionaries.",
      "Commonly used in data analysis and spreadsheets.",
    ],
    "code":
        "import csv\nwith open('data.csv') as f:\n\treader = csv.reader(f)\n\tfor row in reader:\n\t\tprint(row)",
  },
  {
    "title": "JSON Files in Python",
    "points": [
      "JSON (JavaScript Object Notation) is key-value structured.",
      "Use json module for parsing and writing.",
      "json.load() → read JSON, json.dump() → write JSON.",
      "Widely used in APIs and web applications.",
    ],
    "code":
        "import json\nwith open('data.json') as f:\n\tdata = json.load(f)\nprint(data)",
  },
  {
    "title": "Pickle Files in Python",
    "points": [
      "Pickle stores Python objects in binary format.",
      "pickle.dump() → serialize object to file.",
      "pickle.load() → deserialize file to object.",
      "Used for saving models, data, or objects.",
    ],
    "code":
        "import pickle\nwith open('obj.pkl','wb') as f:\n\tpickle.dump({'x':10}, f)",
  },
  {
    "title": "Excel Files in Python",
    "points": [
      "Excel files store tabular data (.xlsx, .xls).",
      "Use openpyxl or pandas for handling Excel.",
      "Supports reading, writing, and modifying sheets.",
      "Useful in business, finance, and data analysis.",
    ],
  },
  {
    "title": "XML Files in Python",
    "points": [
      "XML (Extensible Markup Language) stores structured data.",
      "Use xml.etree.ElementTree for parsing.",
      "Commonly used in web services and configs.",
      "Supports reading and creating XML trees.",
    ],
  },
  {
    "title": "Handling File Paths",
    "points": [
      "Use os module for path operations.",
      "os.path.exists() checks if a file exists.",
      "os.makedirs() creates directories.",
      "Pathlib provides an object-oriented approach.",
    ],
    "code":
        "from pathlib import Path\npath = Path('data.txt')\nprint(path.exists())",
  },
  {
    "title": "Error Handling in File Operations",
    "points": [
      "File operations may raise exceptions (e.g., FileNotFoundError).",
      "Use try-except blocks for safe handling.",
      "Always close files in finally block if not using 'with'.",
      "Prevents program crashes and data loss.",
    ],
    "code":
        "try:\n\tf = open('missing.txt')\nexcept FileNotFoundError:\n\tprint('File not found!')",
  },
  {
    "title": "Conclusion on Files in Python",
    "points": [
      "Python supports text, binary, CSV, JSON, XML, Excel, and more.",
      "Each file type has specialized modules for handling.",
      "File handling is crucial for data-driven applications.",
      "Mastering file operations improves productivity and efficiency.",
    ],
  },
  {
    "title": "Practical Applications",
    "points": [
      "Saving user preferences or application settings to a config file.",
      "Logging application events, errors, and user activity.",
      "Exporting data reports to CSV or Excel files.",
      "Reading and processing large datasets for analysis.",
    ],
    "code":
        "import json\n\nsettings = {'theme': 'dark', 'fontSize': 14}\n\nwith open('config.json', 'w') as f:\n    json.dump(settings, f, indent=4)",
  },
];

class FilesPage extends StatelessWidget {
  const FilesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: fileSlides);
  }
}
