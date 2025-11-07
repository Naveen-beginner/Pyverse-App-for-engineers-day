import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PracticeScreen extends StatefulWidget {
  final List<Map<String, dynamic>> slider;

  const PracticeScreen({super.key, required this.slider});

  @override
  State<PracticeScreen> createState() => _P1State();
}

class _P1State extends State<PracticeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final data = widget.slider[currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text('Practice', style: TextStyle(fontSize: 22)),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Question.',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(data['quest'], style: TextStyle(fontSize: 18)),

                    SizedBox(height: 30),

                    Text(
                      'Instructions: ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 15),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...List.generate(
                          data['instruct'].length,
                          (index) => Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 10,
                            ),
                            child: Text(
                              "${index + 1}. ${data['instruct'][index]}",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),

                    Text(
                      'Smaple Test Cases: ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 15),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...List.generate(
                          data['example'].length,
                          (index) => Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 10,
                            ),
                            child: Text(
                              "${index + 1}. ${data['example'][index]}",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 18),

                    Text(
                      'Solution: ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 15),

                    codeBlock(data['code']),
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

Widget codeBlock(String code) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 13),
    decoration: BoxDecoration(
      color: const Color(0xFF1E1E1E), // dark theme look
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          // ignore: deprecated_member_use
          color: Colors.black.withOpacity(0.15),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: const BoxDecoration(
            color: Color(0xFF2D2D2D),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Code Example",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              IconButton(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: code));
                },
                icon: const Icon(Icons.copy, color: Colors.white70, size: 18),
                tooltip: "Copy",
              ),
            ],
          ),
        ),
        // Code area
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              code,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 15,
                color: Color(0xFFEEEEEE),
                height: 1.5,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
