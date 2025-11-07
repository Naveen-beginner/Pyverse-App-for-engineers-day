import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D1 extends StatelessWidget {
  D1({super.key});

  final List<ContentPage> dq1 = [
    ContentPage(
      title: "Introduction to Django",
      points: [
        "Django is a free and open-source web framework built with Python.",
        "It helps developers build secure and scalable web applications quickly.",
        "Django follows the MVT (Model-View-Template) design pattern.",
        "It comes with an in-built admin panel to manage data easily.",
        "Django uses ORM (Object Relational Mapping) to work with databases.",
        "The default database is SQLite, but Django supports many others.",
        "It includes ready-to-use features like authentication and sessions.",
        "Django encourages clean, reusable, and maintainable code.",
        "It is widely used by companies, startups, and learners worldwide.",
        "With Django, you can create anything from small apps to large platforms.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq1);
  }
}
