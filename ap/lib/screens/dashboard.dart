import 'package:ap/screens/about.dart';
import 'package:ap/screens/courses_screen.dart';
import 'package:ap/screens/django.dart';
import 'package:ap/screens/examples_page.dart';
import 'package:ap/screens/privacy.dart';
import 'package:ap/screens/pymath.dart';
import 'package:ap/screens/python_editor.dart';
import 'package:ap/screens/quiz_page.dart';
import 'package:ap/screens/solve.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Hello, Coder',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 22,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          bottom: TabBar(
            // isScrollable: true,
            indicatorColor: Colors.blue,
            indicatorWeight: 3,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
            unselectedLabelStyle: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 16,
            ),
            padding: EdgeInsets.symmetric(horizontal: 8),
            tabs: [
              Tab(text: "Home"),
              Tab(text: 'Django'),
              Tab(text: "Example"),
              Tab(text: "Quiz"),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PythonEditorScreen()),
                );
              },
              icon: Row(
                children: [Text('Code'), SizedBox(width: 10), Icon(Icons.code)],
              ),
            ),
          ],
          leading: PopupMenuButton(
            icon: Icon(Icons.menu_open_outlined),
            elevation: 1,
            color: Color.fromARGB(255, 255, 255, 255),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            onSelected: (value) {
              switch (value) {
                case 'code_editor':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => PythonEditorScreen()),
                  );
                  break;
                case 'about':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AboutScreen()),
                  );
                  break;
                case 'privacy':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => PrivacyPage()),
                  );
                  break;
                case 'pymath':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => MathForPythonScreen()),
                  );
                  break;
                case 'solve':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SolvePage()),
                  );
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'code_editor',
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                child: Row(
                  children: [
                    Icon(Icons.code_outlined, size: 24),
                    SizedBox(width: 12),
                    Text('Code Editor'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'pymath',
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                child: Row(
                  children: [
                    Icon(Icons.calculate_outlined, size: 24),
                    SizedBox(width: 12),
                    Text('Python - Math'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'solve',
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                child: Row(
                  children: [
                    Icon(Icons.calculate_outlined, size: 24),
                    SizedBox(width: 12),
                    Text('Real - World Examples'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'about',
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, size: 24),
                    SizedBox(width: 12),
                    Text('About'),
                  ],
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: SpeedDial(
          icon: Icons.more_horiz_rounded,
          activeIcon: Icons.close,
          label: Text('More'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.indigoAccent,
          overlayColor: Colors.black,
          overlayOpacity: 0.5, // background dim when open
          spacing: 12,
          // label: Text('More'),
          spaceBetweenChildren: 8,
          children: [
            SpeedDialChild(
              child: const Icon(Icons.code_sharp, color: Colors.white),
              backgroundColor: Colors.blue,
              label: 'Code',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PythonEditorScreen()),
                );
              },
            ),
            SpeedDialChild(
              child: const Icon(Icons.info_outline, color: Colors.white),
              backgroundColor: Colors.green,
              label: 'About',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AboutScreen()),
                );
              },
            ),
            SpeedDialChild(
              child: Icon(Icons.privacy_tip_outlined, color: Colors.white),
              backgroundColor: Colors.deepPurple,
              label: 'Privacy',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PrivacyPage()),
                );
              },
            ),
          ],
        ),

        body: TabBarView(
          children: [
            CoursesScreen(),
            DjangoScreen(),
            PracticeScreen(),
            QuizPage(),
          ],
        ),
      ),
    );
  }
}
