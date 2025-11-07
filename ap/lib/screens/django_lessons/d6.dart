import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D6 extends StatelessWidget {
  D6({super.key});

final List<ContentPage> dq6 = [
    ContentPage(
      title: "Django Admin",
      points: [
        "Django comes with a built-in admin interface to manage app data.",
        "It allows you to add, edit, and delete records without writing code.",
        "The admin site is enabled by default in every Django project.",
        "You need to create a superuser with username and password to access it.",
        "Admin can be accessed by visiting /admin/ in the browser.",
        "Models must be registered in admin.py to appear in the admin panel.",
        "The interface supports search, filtering, and sorting of data.",
        "You can customize the admin dashboard to fit your project needs.",
        "It saves developers time by reducing manual database operations.",
        "Django Admin is a powerful tool for both beginners and professionals.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq6);
  }
}
