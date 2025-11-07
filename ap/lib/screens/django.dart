import 'package:ap/screens/django_lessons/djangoquiz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../screens/djangoscreens.dart';

class DjangoScreen extends StatefulWidget {
  const DjangoScreen({super.key});

  @override
  State<DjangoScreen> createState() => _DjangoScreenState();
}

class _DjangoScreenState extends State<DjangoScreen> {
  final List<Map<String, String>> djangoTopics = [
    {
      "title": "Introduction to Django",
      "desc":
          "Django is a high-level Python web framework that encourages rapid development and clean, pragmatic design.",
    },
    {
      "title": "Django Models",
      "desc":
          "Models define the structure of your database tables. Each model maps to a single table in the database.",
    },
    {
      "title": "Views and URL Routing",
      "desc":
          "Views handle the request/response cycle while URL routing maps URLs to specific views.",
    },
    {
      "title": "Templates",
      "desc":
          "Templates are HTML files that allow embedding dynamic content using Django’s template language.",
    },
    {
      "title": "Forms",
      "desc":
          "Django forms handle rendering HTML form elements, validation, and submission in a simple way.",
    },
    {
      "title": "Django Admin",
      "desc":
          "The built-in admin interface provides a powerful backend dashboard for managing your application data.",
    },
    {
      "title": "Authentication and Authorization",
      "desc":
          "Django includes user authentication, sessions, and permissions for secure access control.",
    },
    {
      "title": "Django REST Framework",
      "desc":
          "DRF is a toolkit for building Web APIs quickly and efficiently on top of Django.",
    },
    {
      "title": "Database Migrations",
      "desc":
          "Migrations track changes to models and update the database schema accordingly.",
    },
    {
      "title": "Testing in Django",
      "desc":
          "Django provides a testing framework to ensure your application is robust and bug-free.",
    },
    {
      "title": "Deployment",
      "desc":
          "Deployment involves hosting your Django app on servers with proper configuration for production.",
    },
  ];

  final djangogo = [
    D1(),
    D2(),
    D3(),
    D4(),
    D5(),
    D6(),
    D7(),
    D8(),
    D9(),
    D10(),
    D11(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   title: Text(
      //     'Django - Backend',
      //     style: TextStyle(
      //       fontWeight: FontWeight.w600,
      //       fontSize: 22,
      //       color: Colors.black87,
      //     ),
      //   ),
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.all(8),
            child: Column(
              children: [
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.topCenter,
                  child: SvgPicture.asset(
                    'assets/images/django.svg',
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 40),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: djangoTopics.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 400,
                      padding: EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 28,
                      ),
                      margin: EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            spreadRadius: 2,
                            blurStyle: BlurStyle.normal,
                            blurRadius: 12,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        spacing: 2,
                        children: [
                          Text(
                            djangoTopics[index]['title']!,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 22,
                              height: 1.4,
                              letterSpacing: 0.6,
                              wordSpacing: 0.7,
                            ),
                          ),

                          SizedBox(height: 14),

                          Text(
                            djangoTopics[index]['desc']!,
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.8,
                              letterSpacing: 0.6,
                              wordSpacing: 0.7,
                            ),
                          ),

                          SizedBox(height: 20),

                          Align(
                            alignment: Alignment.bottomRight,
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => djangogo[index],
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.white,
                                elevation: 0,
                                side: BorderSide(
                                  color: Color.fromARGB(71, 136, 133, 133),
                                  width: 2,
                                ),
                                minimumSize: Size(120, 45),
                                shape: ContinuousRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              child: Text('Read more'),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 28),
                  child: Column(
                    children: [
                      Text(
                        'Attempt',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.6,
                          wordSpacing: 0.7,
                          height: 1.4,
                        ),
                      ),

                      SizedBox(height: 20),

                      Text(
                        'Take the quiz and strengthen your understanding on Django and create full-stack sites',
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 30),

                      OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => Djangoquiz()),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          elevation: 0,
                          side: BorderSide(
                            color: Color.fromARGB(71, 136, 133, 133),
                            width: 2,
                          ),
                          minimumSize: Size(120, 45),
                          shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        child: Text('Start'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
