import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D10 extends StatelessWidget {
  D10({super.key});

  final List<ContentPage> dq10 = [
    ContentPage(
      title: "Testing in Django",
      points: [
        "Testing helps confirm that your Django app works correctly.",
        "Django includes a built-in test framework based on Python’s unittest.",
        "Tests are usually placed in a file called tests.py inside each app.",
        "The command python manage.py test runs all your test cases.",
        "You can write tests for models, views, forms, and APIs.",
        "Django’s TestCase class makes it easy to create and organize tests.",
        "Assertions are used in tests to check if results match expectations.",
        "Testing catches errors early and prevents future bugs.",
        "Automated tests save time compared to manual checking.",
        "With testing, you can build reliable apps and feel confident in your code.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq10);
  }
}
