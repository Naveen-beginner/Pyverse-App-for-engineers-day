import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D11 extends StatelessWidget {
  D11({super.key});

  final List<ContentPage> dq11 = [
    ContentPage(
      title: "Deployment",
      points: [
        "Deployment means making your Django project available online for users.",
        "Before deployment, switch from development mode to production mode.",
        "Update settings like DEBUG, ALLOWED_HOSTS, and database configuration.",
        "Use a production-ready web server like Gunicorn or uWSGI with Django.",
        "Nginx or Apache can be used as reverse proxies to handle traffic.",
        "Static and media files should be collected and served properly.",
        "Databases in production often use PostgreSQL or MySQL instead of SQLite.",
        "Environment variables keep sensitive data like passwords safe.",
        "Cloud platforms such as Heroku, AWS, or DigitalOcean can host Django apps.",
        "Deployment makes your project accessible to the world and ready for real users.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq11);
  }
}
