import 'package:ap/screens/level.dart';
import 'package:ap/screens/practice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedMenu;

  final List<String> topics = [
    "Introduction to Python",
    "Variables and Data Types"
        "Input & Output",
    "Control Flow (if, loops)",
    "Functions",
    "Lists, Tuples, Sets, Dictionaries",
    "Strings & String Operations",
    "File Handling",
    "Projects and more",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'PYTHON',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Learn Python',
                      style: TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.w500,
                        wordSpacing: 1,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      'At your own pace..',
                      style: TextStyle(
                        fontSize: 18,
                        letterSpacing: 1,
                        wordSpacing: 1,
                      ),
                      textAlign: TextAlign.right,
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: SvgPicture.asset(
                        'assets/images/main-learn.svg',
                        height: 150,
                      ),
                    ),
                    SizedBox(height: 26),

                    // Divider(
                    //   color: const Color.fromARGB(177, 158, 158, 158),
                    //   thickness: 2,
                    //   indent: 10,
                    //   endIndent: 10,
                    //   height: 20,
                    // ),
                    SizedBox(height: 20),

                    Text(
                      'Topics covered',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 20),

                    Align(
                      alignment: Alignment.topCenter,
                      child: SvgPicture.asset(
                        'assets/images/home_topic1.svg',
                        height: 100,
                      ),
                    ),

                    SizedBox(height: 30),

                    ...topics.map(
                      (topic) => Padding(
                        padding: EdgeInsets.symmetric(vertical: 1),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: Icon(
                                Icons.check_circle_outline_outlined,
                                color: Colors.green,
                                size: 20,
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 10),
                                child: Text(
                                  topic,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    //
                    SizedBox(height: 20),

                    // Example section
                    Text(
                      'Related Examples',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 20),

                    Align(
                      alignment: Alignment.topCenter,
                      child: SvgPicture.asset(
                        'assets/images/home_topic.svg',
                        height: 150,
                      ),
                    ),

                    SizedBox(height: 20),

                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        width: 380,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(
                          vertical: 2,
                          horizontal: 16,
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
                            ListTile(
                              visualDensity: VisualDensity(vertical: 2),
                              title: Text(
                                'Example',
                                style: TextStyle(height: 1.5, fontSize: 18),
                              ),
                              subtitle: Text(
                                'Prime number check',
                                style: TextStyle(height: 1.4),
                              ),
                              leading: CircleAvatar(
                                child: Icon(Icons.code, size: 20),
                              ),
                              trailing: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => P2()),
                                  );
                                },
                                icon: Icon(
                                  Icons.play_circle_outline_rounded,
                                  color: Colors.black54,
                                ),
                              ),
                            ),

                            Divider(),

                            ListTile(
                              visualDensity: VisualDensity(vertical: 2),
                              title: Text(
                                'Example',
                                style: TextStyle(height: 1.5, fontSize: 18),
                              ),
                              subtitle: Text(
                                'Find factorial',
                                style: TextStyle(height: 1.4),
                              ),
                              leading: CircleAvatar(
                                child: Icon(Icons.code, size: 20),
                              ),
                              trailing: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => P3()),
                                  );
                                },
                                icon: Icon(
                                  Icons.play_circle_outline_rounded,
                                  color: Colors.black54,
                                ),
                              ),
                            ),

                            Divider(),

                            ListTile(
                              visualDensity: VisualDensity(vertical: 2),
                              title: Text(
                                'Example',
                                style: TextStyle(height: 1.5, fontSize: 18),
                              ),
                              subtitle: Text(
                                'Prnt fibonacci series',
                                style: TextStyle(height: 1.4),
                              ),
                              leading: CircleAvatar(
                                child: Icon(Icons.code, size: 20),
                              ),
                              trailing: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => P4()),
                                  );
                                },
                                icon: Icon(
                                  Icons.play_circle_outline_rounded,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 38),

                    Text(
                      'Quizzes',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 20),

                    Align(
                      alignment: Alignment.topCenter,
                      child: SvgPicture.asset(
                        'assets/images/home-example.svg',
                        height: 150,
                      ),
                    ),

                    SizedBox(height: 20),

                    // Quiz section
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        width: 380,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(
                          vertical: 2,
                          horizontal: 16,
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
                            ListTile(
                              visualDensity: VisualDensity(vertical: 2),
                              title: Text(
                                'Introduction',
                                style: TextStyle(height: 1.5, fontSize: 18),
                              ),
                              subtitle: Text(
                                'Test your basic knowledge',
                                style: TextStyle(height: 1.4),
                              ),
                              leading: CircleAvatar(
                                child: Icon(
                                  Icons.checklist_rtl_rounded,
                                  size: 20,
                                ),
                              ),
                              trailing: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => L1()),
                                  );
                                },
                                icon: Icon(
                                  Icons.not_started_outlined,
                                  color: Colors.black54,
                                ),
                              ),
                            ),

                            Divider(),

                            ListTile(
                              visualDensity: VisualDensity(vertical: 2),
                              title: Text(
                                'Variables',
                                style: TextStyle(height: 1.5, fontSize: 18),
                              ),
                              subtitle: Text(
                                'Test your knowledge on variables',
                                style: TextStyle(height: 1.4),
                              ),
                              leading: CircleAvatar(
                                child: Icon(
                                  Icons.checklist_rtl_rounded,
                                  size: 20,
                                ),
                              ),
                              trailing: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => L2()),
                                  );
                                },
                                icon: Icon(
                                  Icons.not_started_outlined,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30), // some space before footer
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  child: Text(
                    "\"Happy Coding & Keep Exploring\" 🎉",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                      height: 2.5, // line height
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
