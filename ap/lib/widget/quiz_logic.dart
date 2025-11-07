import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class QuizScreen extends StatefulWidget {
  final List<Map<String, dynamic>> quizContent;

  const QuizScreen({super.key, required this.quizContent});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = 0;
  int score = 0;

  void checkAnswer(String answer) {
    if (answer == widget.quizContent[currentIndex]['correct']) {
      setState(() {
        score += 10;
      });
    }
  }

  void next() {
    if (currentIndex < widget.quizContent.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      String message = "";
      String imagePath = "";

      if (score >= 0 && score <= widget.quizContent.length * 10 / 2) {
        message = "\"Keep practicing! 💪\"";
        imagePath = "assets/images/low.svg";
      } else if (score > widget.quizContent.length * 10 / 2 &&
          score < widget.quizContent.length * 10) {
        message = "\"Good Job! 😉\"";
        imagePath = "assets/images/medium.svg";
      } else if (score == widget.quizContent.length * 10) {
        message = "\"Excellent! 🎉\"";
        imagePath = "assets/images/high.svg";
      }

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Dialog(
            insetPadding: EdgeInsets.zero,
            backgroundColor: Colors.white,
            child: Container(
              width: 400,
              height: 500,
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 14),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Score card: ',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 20),
                  SvgPicture.asset(
                    imagePath,
                    width: 200,
                    // height: 100,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: 18),
                  Text(
                    'Your Score',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                  ),

                  SizedBox(height: 18),

                  Text(
                    "$score/${widget.quizContent.length * 10}",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                      color: Colors.deepPurpleAccent,
                    ),
                  ),

                  SizedBox(height: 18),

                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 18),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: Colors.white,
                      disabledBackgroundColor: Color.fromARGB(9, 188, 66, 66),
                      fixedSize: Size(130, 60),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    child: Text('Return'),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        toolbarHeight: 65,
        title: Text(
          'Test',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
        ),
        automaticallyImplyLeading: false,
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question.',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black45,
                    ),
                  ),

                  Text(
                    '${currentIndex + 1} / ${widget.quizContent.length}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black45,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Text(
                // Accessing question from the current index
                widget.quizContent[currentIndex]['question'],
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
              ),

              SizedBox(height: 30),

              ...widget.quizContent[currentIndex]['options'].map((option) {
                return InkWell(
                  onTap: () {
                    checkAnswer(option);
                    next();
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    // height: 50,
                    margin: EdgeInsets.all(12),
                    padding: EdgeInsetsDirectional.symmetric(
                      vertical: 32,
                      horizontal: 1,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.08),
                          spreadRadius: 1,
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      child: Row(
                        children: [
                          SizedBox(width: 16),
                          Text(
                            option,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
