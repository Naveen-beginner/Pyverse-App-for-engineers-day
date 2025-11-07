import '../screens/screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CoursesScreen extends StatelessWidget {
  CoursesScreen({super.key});

  final List<Map<String, String>> pythonCourseTopics = [
    {"title": "Intro", "subtitle": "Overview & features"},
    {"title": "Install and Setup", "subtitle": "Install & IDE setup"},
    {"title": "First Program", "subtitle": "Run your script"},
    {"title": "Variables, Data Types", "subtitle": "Numbers & text"},
    {"title": "Input and Output", "subtitle": "Input & output"},
    {"title": "Operators", "subtitle": "Math & logic"},
    {"title": "Conditions", "subtitle": "If, elif, else"},
    {"title": "Loops", "subtitle": "For & while"},
    {"title": "Loop Control", "subtitle": "Break & continue"},
    {"title": "Functions", "subtitle": "Reusable blocks"},
    {"title": "Lists", "subtitle": "Multiple items"},
    {"title": "Tuples", "subtitle": "Fixed sequence"},
    {"title": "Sets", "subtitle": "Unique items"},
    {"title": "Dictionaries", "subtitle": "Key-value data"},
    {"title": "Strings", "subtitle": "Work with text"},
    {"title": "Type Casting", "subtitle": "Convert & check"},
    {"title": "Error Handling", "subtitle": "Try & except"},
    {"title": "Modules & Imports", "subtitle": "Use libraries"},
    {"title": "Custom Modules", "subtitle": "Make your own"},
    {"title": "Files", "subtitle": "Read & write"},
    {"title": "Projects", "subtitle": "Mini projects"},
  ];

  final List<Widget> pythonCoursePages = [
    IntroPage(),
    InstallSetupPage(),
    FirstProgramPage(),
    VariablesPage(),
    InputOutputPage(),
    OperatorsPage(),
    ConditionsPage(),
    LoopsPage(),
    LoopControlPage(),
    FunctionsPage(),
    ListsPage(),
    TuplesPage(),
    SetsPage(),
    DictionariesPage(),
    StringsPage(),
    TypeCastingPage(),
    ErrorHandlingPage(),
    ModulesImportsPage(),
    CustomModulesPage(),
    FilesPage(),
    ProjectsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   title: Text(
      //     'Contents',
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
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: SvgPicture.asset(
                        'assets/images/course.svg',
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(height: 10),

                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        width: double.infinity,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(
                          vertical: 1,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            // width: 3,
                            color: const Color.fromARGB(94, 210, 210, 210),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: pythonCourseTopics.length,
                              itemBuilder: (context, index) {
                                final topic = pythonCourseTopics[index];
                                return Column(
                                  children: [
                                    ListTile(
                                      visualDensity: VisualDensity(vertical: 2),
                                      title: Text(
                                        topic["title"]!,
                                        style: TextStyle(
                                          height: 1.5,
                                          fontSize: 18,
                                        ),
                                      ),
                                      subtitle: Text(
                                        topic["subtitle"]!,
                                        style: TextStyle(height: 1.4),
                                      ),
                                      leading: CircleAvatar(
                                        child: Text("${index + 1}"),
                                      ),
                                      trailing: IconButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  pythonCoursePages[index],
                                            ),
                                          );
                                        },
                                        icon: Icon(
                                          Icons.play_circle_outline_rounded,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ),
                                    Divider(
                                      thickness: 1,
                                      color: Colors.grey.shade300,
                                      indent: 16,
                                      endIndent: 16,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
