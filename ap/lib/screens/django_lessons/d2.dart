import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D2 extends StatelessWidget {
  D2({super.key});

  final List<ContentPage> dq2 = [
    ContentPage(
      title: "Basics of Django Model",
      points: [
        "A model in Django represents a table in the database.",
        "Each model is a Python class, and each field is a database column.",
        "Models make it easy to manage and interact with data in your app.",
        "Django automatically creates SQL queries from your model code.",
        "Common field types include CharField, IntegerField, and DateField.",
        "Models are stored inside the models.py file of each app.",
        "You can relate models using ForeignKey, OneToOneField, or ManyToManyField.",
        "After defining models, run makemigrations and migrate to update the database.",
        "Django models work with ORM, so you write Python code instead of SQL.",
        "Models make your app data organized, reusable, and secure.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq2);
  }
}
