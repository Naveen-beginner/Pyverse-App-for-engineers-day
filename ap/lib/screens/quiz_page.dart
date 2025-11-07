import 'package:ap/screens/level.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class QuizPage extends StatelessWidget {
  QuizPage({super.key});

  final quizzes = [
    L1(),
    L2(),
    L3(),
    L4(),
    L5(),
    L6(),
    L7(),
    L8(),
    L9(),
    L10(),
    L11(),
  ];

  final List<Map<String, String>> quizList = [
    {"title": "Intro Basics", "subtitle": "Setup & Programs"},
    {"title": "Variables", "subtitle": "Types & Input"},
    {"title": "Operators", "subtitle": "Math & Logic"},
    {"title": "Control Flow", "subtitle": "If & Loops"},
    {"title": "Functions", "subtitle": "Define & Call"},
    {"title": "Collections", "subtitle": "Lists & Dicts"},
    {"title": "Strings", "subtitle": "Methods & Use"},
    {"title": "Type Casting", "subtitle": "Convert Types"},
    {"title": "Error Handling", "subtitle": "Try & Except"},
    {"title": "Modules", "subtitle": "Import & Custom"},
    {"title": "Files", "subtitle": "Read & Write"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   title: Text(
      //     'Tests',
      //     style: TextStyle(
      //       fontWeight: FontWeight.w500,
      //       fontSize: 20,
      //       color: Colors.black87,
      //     ),
      //   ),
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Align(
                    alignment: Alignment.topCenter,
                    child: SvgPicture.asset(
                      'assets/images/quiz.svg',
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20),
                        ListView.builder(
                          itemCount: quizList.length,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(quizList[index]['title']!),
                              subtitle: Text(quizList[index]['subtitle']!),
                              leading: CircleAvatar(
                                child: Text('${index + 1}'),
                              ),
                              trailing: IconButton(
                                icon: Icon(Icons.not_started_outlined),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => quizzes[index],
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
