import 'package:ap/widget/django_logic.dart';
import 'package:flutter/material.dart';
import 'package:ap/models/django_model.dart';

class D3 extends StatelessWidget {
  D3({super.key});

  final List<ContentPage> dq3 = [
    ContentPage(
      title: "Views and URL Routing in Django",
      points: [
        "A view in Django is a function or class that handles a request and returns a response.",
        "Views are written inside the views.py file of each app.",
        "Views can return HTML pages, JSON data, or even simple text.",
        "URL routing connects a web address (URL) to the correct view.",
        "All URL patterns are usually defined in the urls.py file.",
        "You can organize routes by including app-specific urls.py files.",
        "The path() function is commonly used to map a URL to a view.",
        "Dynamic routes allow passing values like IDs through the URL.",
        "Views and URL routing work together to control how users navigate the site.",
        "This system makes Django apps clean, organized, and easy to maintain.",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPageScreen(pages: dq3);
  }
}
