import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D8 extends StatelessWidget {
  D8({super.key});

  final List<ContentPage> dq8 = [
    ContentPage(
      title: "Django REST Framework",
      points: [
        "Django REST Framework (DRF) is a toolkit for building Web APIs with Django.",
        "It makes it simple to send and receive data in formats like JSON.",
        "DRF allows you to create APIs for web apps, mobile apps, and other services.",
        "It provides powerful features like authentication, permissions, and throttling.",
        "Serializers in DRF convert complex data types into JSON and back.",
        "Viewsets and routers help organize API endpoints efficiently.",
        "You can test API endpoints easily using the built-in browsable API.",
        "DRF supports both function-based and class-based views.",
        "It integrates smoothly with Django’s ORM and authentication system.",
        "With DRF, you can build modern, scalable, and secure applications quickly.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq8);
  }
}
