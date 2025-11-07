import 'package:flutter/material.dart';
import '../../widget/slide_logic.dart';

final List<Map<String, dynamic>> pythonSetupSlides = [
  {
    "title": "Introduction to Python Setup",
    "points": [
      "Python is a popular and beginner-friendly programming language.",
      "Before you can start writing code, you need to set up your development environment.",
      "A proper setup ensures smooth development and execution.",
      "We’ll cover installation, tools, and best practices step by step.",
    ],
  },
  {
    "title": "Check Existing Python Installation",
    "points": [
      "Python may already be installed on your system.",
      "Open your terminal (on macOS/Linux) or Command Prompt (on Windows).",
      "Type `python --version` or `python3 --version` and press Enter.",
      "If version appears, Python is installed. Otherwise, install it.",
    ],
    "code": "python --version\npython3 --version",
  },
  {
    "title": "Download Python",
    "points": [
      "Go to the official Python website: https://www.python.org.",
      "Navigate to the 'Downloads' section and choose the latest stable version for your operating system.",
      "Download the appropriate installer (for Windows, macOS, or Linux).",
      "Always prefer the Long-Term Support (LTS) release for stability.",
    ],
  },
  {
    "title": "Install Python on Windows",
    "points": [
      "Run the downloaded .exe installer.",
      "IMPORTANT: Check the box that says 'Add Python to PATH' before you click 'Install Now'.",
      "Click 'Install Now' to proceed with the recommended default setup.",
      "Wait until installation completes successfully.",
    ],
  },
  {
    "title": "Install Python on Mac",
    "points": [
      "Download the .pkg installer from python.org.",
      "Double-click the downloaded .pkg file and follow the on-screen instructions.",
      "Newer versions of macOS often come with Python 3 pre-installed.",
      "Verify installation using terminal command.",
    ],
    "code": "python3 --version",
  },
  {
    "title": "Install Python on Linux",
    "points": [
      "Most Linux distros come with Python pre-installed.",
      "It's good practice to update your package manager's repositories first.",
      "Use your distribution's package manager, like `apt` (for Debian/Ubuntu) or `yum` (for CentOS).",
      "Verify installation after completion.",
    ],
    "code": "sudo apt update\nsudo apt install python3\npython3 --version",
  },
  {
    "title": "Set Up IDE (Code Editor)",
    "points": [
      "Install an IDE or code editor for writing Python.",
      "Popular choices include VS Code, PyCharm, and Jupyter Notebook.",
      "Visual Studio Code (VS Code) is a great lightweight and beginner-friendly option.",
      "IDE provides syntax highlighting, debugging, and extensions.",
    ],
  },
  {
    "title": "Verify Setup with Hello World",
    "points": [
      "Open your IDE or terminal.",
      "Create a new file (e.g., `hello.py`) and write a simple program.",
      "Run the script from your terminal (`python hello.py`) and check the output.",
      "If it prints correctly, setup is successful.",
    ],
    "code": "print(\"Hello, World!\")",
  },
  {
    "title": "Install pip (Package Manager)",
    "points": [
      "pip helps you install and manage Python packages.",
      "It usually comes pre-installed with Python 3.4 and newer.",
      "Verify it's installed by typing `pip --version` or `pip3 --version` in your terminal.",
      "If missing, download from pip official website.",
    ],
    "code": "pip --version\npip3 --version",
  },
  {
    "title": "Set Up Virtual Environments",
    "points": [
      "Virtual environments keep projects isolated.",
      "They prevent package version conflicts between different projects.",
      "Create one in your project folder with: `python -m venv env`.",
      "Activate before installing project dependencies.",
    ],
    "code":
        "python -m venv env\nsource env/bin/activate   # Mac/Linux\nenv\\Scripts\\activate     # Windows",
  },
  {
    "title": "Next Steps",
    "points": [
      "Congratulations! Your Python setup is complete.",
      "You can now explore Python basics and libraries.",
      "Start small projects to build confidence.",
      "Keep updating Python and packages for security and performance.",
    ],
  },
];

class InstallSetupPage extends StatelessWidget {
  const InstallSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideScreen(slides: pythonSetupSlides);
  }
}
