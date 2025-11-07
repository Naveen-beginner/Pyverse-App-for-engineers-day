import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> moduleImportsSlides = [
  {
    "title": "Introduction to Python Modules",
    "points": [
      "Modules are files that contain Python code, functions, and classes.",
      "They help organize code into reusable components.",
      "Python has built-in and third-party modules.",
      "Modules are imported using the 'import' statement.",
    ],
    "code": "import math\nprint(math.sqrt(16))",
  },
  {
    "title": "Different Ways to Import Modules",
    "points": [
      "import module → imports the whole module.",
      "import module as alias → short name for module.",
      "from module import function → imports specific function/class.",
      "from module import * → imports all names.",
      "Using `import *` is not recommended as it can cause name conflicts and make code harder to read.",
    ],
    "code":
        "import math as m\nfrom random import randint\nprint(m.pi, randint(1, 10))",
  },
  {
    "title": "Built-in Modules Overview",
    "points": [
      "Python comes with a rich set of built-in modules.",
      "They cover math, random numbers, date/time, file handling, etc.",
      "No installation needed, just import and use.",
      "They greatly reduce development time by providing ready-to-use functionality.",
    ],
    "code":
        "import os\n\n# Get the current working directory\nprint(os.getcwd())",
  },
  {
    "title": "Math Module",
    "points": [
      "Provides mathematical functions and constants.",
      "Common functions: sqrt(), pow(), factorial().",
      "Constants: pi, e.",
      "Used in scientific and engineering applications.",
    ],
    "code": "import math\nprint(math.factorial(5))\nprint(math.pi)",
  },
  {
    "title": "Random Module",
    "points": [
      "Generates pseudo-random numbers.",
      "Functions: randint(), choice(), shuffle(), random().",
      "Used in simulations, gaming, testing.",
      "Helps in data sampling.",
    ],
    "code":
        "import random\nprint(random.randint(1,100))\nprint(random.choice(['a','b','c']))",
  },
  {
    "title": "Datetime Module",
    "points": [
      "Handles dates and times effectively.",
      "Classes: date, time, datetime, timedelta.",
      "Supports formatting and parsing time strings.",
      "Useful in logging, scheduling, and real-world apps.",
    ],
    "code":
        "import datetime\nnow = datetime.datetime.now()\nprint(now.strftime(\"%Y-%m-%d %H:%M:%S\"))",
  },
  {
    "title": "OS Module",
    "points": [
      "Interacts with the operating system.",
      "Functions for file paths, directories, and environment variables.",
      "os.getcwd() → current directory, os.listdir() → list files.",
      "os.remove() → delete file, os.mkdir() → create folder.",
    ],
    "code": "import os\nprint(os.getcwd())\nprint(os.listdir())",
  },
  {
    "title": "Sys Module",
    "points": [
      "Provides access to Python system-related parameters.",
      "sys.argv → command line arguments.",
      "sys.version → Python version details.",
      "sys.exit() → exit program safely.",
    ],
    "code": "import sys\nprint(sys.version)\nprint(sys.argv)",
  },
  {
    "title": "JSON Module",
    "points": [
      "Used for working with JSON data.",
      "json.dumps() → convert Python object to JSON string.",
      "json.loads() → parse JSON string to Python object.",
      "Essential in web APIs and data exchange.",
      "JSON is a lightweight, human-readable data format.",
    ],
    "code":
        "import json\n\n# Python object to JSON string\nperson = {\"name\":\"John\", \"age\":30}\njson_str = json.dumps(person)\nprint(f'JSON String: {json_str}')\n\n# JSON string back to Python object\nperson_obj = json.loads(json_str)\nprint(f'Python Object: {person_obj}')",
  },
  {
    "title": "Collections Module",
    "points": [
      "Provides specialized data structures.",
      "Counter → counts elements, deque → double-ended queue.",
      "defaultdict → dictionary with default values.",
      "namedtuple → lightweight object with named fields.",
    ],
    "code": "from collections import Counter\nprint(Counter(\"banana\"))",
  },
  {
    "title": "Itertools Module",
    "points": [
      "Provides advanced iteration tools.",
      "Functions: count(), cycle(), permutations(), combinations().",
      "Helps in efficient looping.",
      "Useful in data science and algorithm problems.",
    ],
    "code": "import itertools\nprint(list(itertools.permutations([1,2,3])))",
  },
  {
    "title": "Regular Expressions (re Module)",
    "points": [
      "Used for string pattern matching.",
      "Functions: search(), match(), findall(), sub().",
      "Supports regex syntax for powerful searches.",
      "Essential in text processing and validation.",
    ],
    "code":
        "import re\npattern = r'\\d+'\nprint(re.findall(pattern, 'Order 123, Price 45'))",
  },
  {
    "title": "Statistics Module",
    "points": [
      "Provides statistical calculations.",
      "Functions: mean(), median(), mode(), stdev().",
      "Simplifies data analysis tasks.",
      "Often used in data science and finance.",
    ],
    "code":
        "import statistics\nnums = [1,2,3,4,5]\nprint(statistics.mean(nums))",
  },
  {
    "title": "Important Third-Party Modules",
    "points": [
      "NumPy → numerical computing and arrays.",
      "Pandas → data analysis and manipulation.",
      "Matplotlib → data visualization.",
      "Requests → HTTP requests for web APIs.",
      "These are installed using `pip`, Python's package manager.",
    ],
    "code":
        "# In your terminal, you would run:\npip install numpy\npip install pandas",
  },
  {
    "title": "Best Practices in Importing",
    "points": [
      "Group imports: standard library, third-party, then your own modules.",
      "Import only the specific functions/classes you need.",
      "Use aliases for long module names.",
      "Avoid using from module import *.",
      "Organize imports at the top of the file.",
    ],
  },
  {
    "title": "Conclusion on Modules",
    "points": [
      "Modules help organize and reuse code.",
      "Python provides powerful built-in and external modules.",
      "They reduce development effort significantly.",
      "Mastering modules boosts efficiency and confidence.",
    ],
  },
];

class ModulesImportsPage extends StatelessWidget {
  const ModulesImportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: moduleImportsSlides);
  }
}
