import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D9 extends StatelessWidget {
  D9({super.key});

  final List<ContentPage> dq9 = [
    ContentPage(
      title: "Database Migration",
      points: [
        "Database migration is the process of applying changes in models to the database.",
        "Django provides commands to keep the database in sync with your code.",
        "makemigrations creates migration files based on model changes.",
        "migrate applies those migration files to update the database schema.",
        "Migrations help you add, remove, or change fields without losing data.",
        "Each migration is stored as a file inside the migrations folder of an app.",
        "You can run migrations step by step or roll them back if needed.",
        "Django tracks applied migrations to avoid repeating them.",
        "Migrations make teamwork easier by keeping all databases consistent.",
        "They ensure your app evolves smoothly without breaking the database.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq9);
  }
}
