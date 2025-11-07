import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D4 extends StatelessWidget {
  D4({super.key});

  final List<ContentPage> dq4 = [
    ContentPage(
      title: "Templates in Django",
      points: [
        "Templates in Django are used to design the user interface of a web app.",
        "They allow you to create dynamic HTML pages with embedded Python-like code.",
        "Templates use the Django Template Language (DTL) for logic like loops and conditions.",
        "A template file usually ends with the .html extension.",
        "You can pass data from views to templates using context dictionaries.",
        "Template inheritance lets you reuse layouts across multiple pages.",
        "The base.html file is often used as a main layout for the project.",
        "Static files like CSS, JavaScript, and images can be included in templates.",
        "The render() function in views connects templates with data.",
        "Templates make web apps more interactive, organized, and user-friendly.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq4);
  }
}
