import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D5 extends StatelessWidget {
  D5({super.key});

  final List<ContentPage> dq5 = [
    ContentPage(
      title: "Forms in Django",
      points: [
        "Forms in Django are used to collect and process user input.",
        "They help handle tasks like login, registration, and data submission.",
        "Django provides a powerful Form class to create and manage forms.",
        "Forms automatically include validation to check user input.",
        "You can create forms manually or use ModelForm to link them with models.",
        "ModelForm saves time by directly mapping form fields to database fields.",
        "Django forms support built-in widgets like text boxes, checkboxes, and dropdowns.",
        "Error messages are automatically displayed if the input is invalid.",
        "Forms can be styled with CSS for a better user experience.",
        "Django forms make web apps interactive, safe, and user-friendly.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq5);
  }
}
