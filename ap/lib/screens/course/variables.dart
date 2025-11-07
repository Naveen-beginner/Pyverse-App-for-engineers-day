import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> variablesSlides = [
  {
    "title": "Introduction to Variables",
    "points": [
      "Variables store values that can be used later in the program.",
      "Think of them as labeled boxes where you can keep information.",
      "In Python, you don’t need to declare types explicitly.",
      "Variables make programs flexible and reusable.",
      "You can change the value of a variable at any time.",
    ],
  },
  {
    "title": "Rules for Naming Variables",
    "points": [
      "Variable names must start with a letter or underscore (_).",
      "The rest of the name can contain letters, numbers, and underscores.",
      "They cannot start with numbers or contain special symbols like !, @, #, \$.",
      "Names are case-sensitive (age, Age, AGE are different).",
      "Avoid using Python keywords like 'if', 'for', 'while' as variable names.",
      "Use descriptive names for better readability.",
    ],
    "code":
        "# Valid variable names\nuser_name = \"Alice\"\n_age = 25\nuser2 = \"Bob\"\n\n# Invalid variable names (will cause errors)\n# 2user = \"Bob\"  (starts with a number)\n# user-name = \"Alice\" (contains a hyphen)",
  },
  {
    "title": "Assigning Values",
    "points": [
      "Use '=' to assign values to variables.",
      "Python allows single and multiple assignments.",
      "Values can be numbers, text, or other data types.",
      "Variables can change during program execution.",
      "You can assign the value of one variable to another.",
    ],
    "code":
        "x = 5\ny = \"Hello\"\n\n# Multiple assignment\na, b, c = 1, 2, 3\n\n# Assigning one variable to another\nz = x\nprint(z) # Output will be 5",
  },
  {
    "title": "Dynamic Typing in Python",
    "points": [
      "Python automatically detects variable type.",
      "You can assign different types to the same variable.",
      "This makes Python flexible but requires caution.",
      "Use type() function to check variable type.",
    ],
    "code":
        "x = 10          # x is an integer\nprint(type(x))  # <class 'int'>\n\nx = \"Python\"    # Now x is a string\nprint(type(x))  # <class 'str'>",
  },
  {
    "title": "Variable Data Types",
    "points": [
      "Common types: int, float, str, bool, list, tuple, dict.",
      "Type depends on the value assigned.",
      "Python handles conversion automatically in many cases.",
      "Data types define how values can be used.",
    ],
    "code":
        "num = 42       # Integer\npi = 3.14      # Float (decimal number)\nname = \"Bob\"   # String (text)\nstatus = True  # Boolean (True/False)",
  },
  {
    "title": "Constants in Python",
    "points": [
      "Python has no true constant keyword.",
      "A constant is a variable whose value should not be changed.",
      "By convention, constants are written in UPPERCASE.",
      "Used for values that should not change.",
      "Helps improve code readability and maintainability.",
    ],
    "code": "PI = 3.14159\nAPP_NAME = \"MyApp\"",
  },
  {
    "title": "Deleting Variables",
    "points": [
      "Variables can be deleted using the del keyword.",
      "After deletion, the variable is no longer accessible.",
      "This frees up the memory used by the variable.",
      "Be careful not to delete variables still in use.",
    ],
    "code": "x = 100\nprint(x)\ndel x\n# print(x)  # This will cause an error",
  },
  {
    "title": "Global vs Local Variables",
    "points": [
      "Local variables are defined inside a function.",
      "Local variables can only be used inside that function.",
      "Global variables are accessible throughout the program.",
      "Use 'global' keyword to modify global variables inside functions.",
      "Best practice: minimize global variables for cleaner code.",
    ],
    "code":
        "x = 10  # This is a global variable\n\ndef my_function():\n\ty = 5 # This is a local variable\n\tprint(x) # Can access global x\n\nmy_function()\n# print(y) # This would cause an error",
  },
  {
    "title": "Variable Casting",
    "points": [
      "Casting converts variables from one type to another.",
      "Use int(), float(), str(), etc. for conversions.",
      "Prevents errors when working with mixed types.",
      "Helps ensure correct program logic.",
    ],
    "code":
        "x = \"5\"      # x is a string\ny = int(x)   # y is an integer\n\nprint(y + 10) # Now we can do math\n\nnum = 3.7\nprint(int(num)) # Converts float to int (truncates)\nprint(str(num)) # Converts float to string",
  },
  {
    "title": "Best Practices with Variables",
    "points": [
      "Use meaningful names (e.g., student_name, total_score).",
      "Keep variable scope as small as possible.",
      "Follow naming conventions (snake_case).",
      "Avoid using built-in function names (like list, str) as variable names.",
    ],
  },
  {
    "title": "Conclusion and Next Steps",
    "points": [
      "Variables are the foundation of Python programming.",
      "They make code readable, reusable, and flexible.",
      "Practice with different types and operations.",
      "Next, explore collections like lists, tuples, and dictionaries.",
    ],
  },
];

class VariablesPage extends StatelessWidget {
  const VariablesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: variablesSlides);
  }
}
