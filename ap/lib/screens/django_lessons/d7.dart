import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D7 extends StatelessWidget {
  D7({super.key});

  final List<ContentPage> dq7 = [
    ContentPage(
      title: "Authentication and Authorization",
      points: [
        "Authentication is the process of verifying who a user is.",
        "Authorization decides what actions a user is allowed to perform.",
        "Django provides a built-in authentication system for user login and logout.",
        "It supports creating and managing users, groups, and permissions.",
        "You can use the User model to store usernames, emails, and passwords.",
        "Passwords are securely stored using hashing for safety.",
        "Authorization is handled through permissions linked to users or groups.",
        "Django makes it easy to restrict access to certain views using decorators.",
        "The admin interface allows managing user roles and access levels.",
        "Together, authentication and authorization make apps secure and reliable.",
      ],
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq7);
  }
}
