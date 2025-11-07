import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SlideScreen extends StatefulWidget {
  final List<Map<String, dynamic>> slides;

  const SlideScreen({super.key, required this.slides});

  @override
  State<SlideScreen> createState() => _SlideScreenState();
}

class _SlideScreenState extends State<SlideScreen> {
  int currentIndex = 0;

  void next() {
    if (currentIndex < widget.slides.length - 1) {
      setState(() {
        currentIndex++;
      });
    }
  }

  void prev() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final topic = widget.slides[currentIndex];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        title: Text(
          'Python Course',
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        titleSpacing: 24,
        toolbarHeight: 70,
        shadowColor: Colors.black26,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(12),
            bottomRight: Radius.circular(12),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            SlideProgressBar(
              currentIndex: currentIndex,
              totalSlides: widget.slides.length,
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (details) {
                  double screenWidth = MediaQuery.of(context).size.width;
                  double dx = details.localPosition.dx;

                  setState(() {
                    if (dx < screenWidth / 2) {
                      prev();
                    } else {
                      next();
                    }
                  });
                },
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 20,
                        ),
                        child: Text(
                          topic['title'],
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              ...(topic['points'] as List<dynamic>).map(
                                (point) => Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Icon(
                                        Icons.check_circle_outline_outlined,
                                        color: Color.fromARGB(
                                          255,
                                          255,
                                          206,
                                          59,
                                        ),
                                        size: 24,
                                      ),
                                      const SizedBox(width: 16),
                                      Flexible(
                                        child: Text(
                                          point,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            letterSpacing: 0.7,
                                            wordSpacing: 1,
                                            height: 1.8,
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
                      ),

                      ...(topic['code'] != null
                          ? [codeBlock(topic['code'])]
                          : []),
                    ],
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(30),
                  child: ElevatedButton(
                    onPressed: (currentIndex > 0) ? prev : null,
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: Colors.white,
                      disabledBackgroundColor: Color.fromARGB(9, 188, 66, 66),
                      fixedSize: Size(130, 60),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: const [
                        Icon(Icons.arrow_back_outlined),
                        SizedBox(width: 10),
                        Text("Prev", style: TextStyle(fontSize: 18)),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: ElevatedButton(
                    onPressed: (currentIndex == widget.slides.length - 1)
                        ? () => Navigator.pop(context)
                        : next,
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: Colors.white,
                      disabledBackgroundColor: Color.fromARGB(9, 188, 66, 66),
                      fixedSize: Size(130, 60),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          (currentIndex == widget.slides.length - 1)
                              ? "Done"
                              : "Next",
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          (currentIndex == widget.slides.length - 1)
                              ? Icons.check_circle_outlined
                              : Icons.arrow_forward,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SlideProgressBar extends StatelessWidget {
  final int currentIndex;
  final int totalSlides;

  const SlideProgressBar({
    super.key,
    required this.currentIndex,
    required this.totalSlides,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        height: 18,
        width: MediaQuery.of(context).size.width * 0.75,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: (currentIndex + 1) / totalSlides,
            backgroundColor: Color.fromARGB(133, 155, 240, 255),
            valueColor: AlwaysStoppedAnimation(
              Colors.deepPurpleAccent.shade100,
            ),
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
