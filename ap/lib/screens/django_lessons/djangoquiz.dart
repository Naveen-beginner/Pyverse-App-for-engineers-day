import 'package:flutter/material.dart';
import '../../widget/quiz_logic.dart';

final List<Map<String, dynamic>> dq = [
  {
    "question": "What is Django?",
    "options": [
      "A programming language",
      "A Python web framework",
      "A database",
      "A text editor",
    ],
    "correct": "A Python web framework",
  },
  {
    "question": "Which programming language is Django built on?",
    "options": ["Java", "Python", "C++", "PHP"],
    "correct": "Python",
  },
  {
    "question": "Django follows which design pattern?",
    "options": [
      "MVC (Model View Controller)",
      "MVT (Model View Template)",
      "MVP (Model View Presenter)",
      "MVVM (Model View ViewModel)",
    ],
    "correct": "MVT (Model View Template)",
  },
  {
    "question": "Django is free and open-source.",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "What does ORM stand for in Django?",
    "options": [
      "Object Relational Mapping",
      "Online Resource Manager",
      "Object Reference Model",
      "Open Resource Management",
    ],
    "correct": "Object Relational Mapping",
  },
  {
    "question": "Which command is used to start a new Django project?",
    "options": [
      "django-admin startapp",
      "django-admin startproject",
      "python runserver",
      "django-admin run",
    ],
    "correct": "django-admin startproject",
  },
  {
    "question": "Which command is used to start a new Django app?",
    "options": [
      "django-admin startproject",
      "python create app",
      "django-admin startapp",
      "django start",
    ],
    "correct": "django-admin startapp",
  },
  {
    "question": "Django provides an in-built admin interface.",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question": "Which file in a Django project stores database settings?",
    "options": ["urls.py", "views.py", "settings.py", "models.py"],
    "correct": "settings.py",
  },
  {
    "question": "What does the file urls.py do in Django?",
    "options": [
      "Defines database models",
      "Maps URLs to views",
      "Stores static files",
      "Handles templates",
    ],
    "correct": "Maps URLs to views",
  },
  {
    "question": "Which command runs the development server in Django?",
    "options": [
      "python manage.py run",
      "python manage.py runserver",
      "django run",
      "django-admin serve",
    ],
    "correct": "python manage.py runserver",
  },
  {
    "question": "Django can only work with SQLite database.",
    "options": ["True", "False"],
    "correct": "False",
  },
  {
    "question": "Which file defines database models in Django?",
    "options": ["models.py", "views.py", "urls.py", "settings.py"],
    "correct": "models.py",
  },
  {
    "question":
        "Which Django file defines the application logic (functions or classes)?",
    "options": ["models.py", "views.py", "admin.py", "apps.py"],
    "correct": "views.py",
  },
  {
    "question": "What is the default database engine in Django?",
    "options": ["PostgreSQL", "MySQL", "SQLite", "Oracle"],
    "correct": "SQLite",
  },
  {
    "question": "Which command is used to apply database migrations?",
    "options": [
      "python manage.py migrate",
      "python manage.py makemigrations",
      "python migrate",
      "django-admin db",
    ],
    "correct": "python manage.py migrate",
  },
  {
    "question": "Which Django command creates migration files?",
    "options": [
      "python manage.py migrate",
      "python manage.py makemigrations",
      "django-admin update",
      "django create migration",
    ],
    "correct": "python manage.py makemigrations",
  },
  {
    "question": "Django supports template inheritance.",
    "options": ["True", "False"],
    "correct": "True",
  },
  {
    "question":
        "Which Django component is responsible for rendering HTML pages?",
    "options": ["Views", "Models", "Templates", "Middleware"],
    "correct": "Templates",
  },
  {
    "question": "Middleware in Django is used for?",
    "options": [
      "Database operations",
      "Processing requests and responses",
      "Storing user data",
      "Creating models",
    ],
    "correct": "Processing requests and responses",
  },
  {
    "question":
        "Which Django file is used to register models in the admin interface?",
    "options": ["views.py", "admin.py", "models.py", "urls.py"],
    "correct": "admin.py",
  },
  {
    "question": "Can Django be used to build REST APIs?",
    "options": ["Yes", "No"],
    "correct": "Yes",
  },
];

class Djangoquiz extends StatelessWidget {
  const Djangoquiz({super.key});

  @override
  Widget build(BuildContext context) {
    return QuizScreen(quizContent: dq);
  }
}
