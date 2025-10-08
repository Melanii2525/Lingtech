import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lingtech/percakapan.dart';

class LatihanPercakapan extends StatefulWidget {
  const LatihanPercakapan ({super.key});

  @override
  State<LatihanPercakapan> createState() => _LatihanPercakapanState();
}

class _LatihanPercakapanState extends State<LatihanPercakapan> {
  List<dynamic> questions = [];
  int currentIndex = 0;
  String? selectedAnswer;
  bool isAnswered = false;
  int score = 0;
  bool isFinished = false;

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  Future<void> loadQuestions() async {
    final String jsonString =
        await rootBundle.loadString('assets/soal/percakapan.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    setState(() {
      questions = jsonData;
    });
  }

  void checkAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
      isAnswered = true;

      if (selectedAnswer == questions[currentIndex]['jawaban']) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentIndex < questions.length - 1) {
        currentIndex++;
        selectedAnswer = null;
        isAnswered = false;
      } else {
        isFinished = true;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      currentIndex = 0;
      selectedAnswer = null;
      isAnswered = false;
      score = 0;
      isFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (isFinished) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Skor Akhir Kamu",
                  style: GoogleFonts.lexendDeca(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF3F51B5)),
                ),
                const SizedBox(height: 20),
                Text(
                  "$score / ${questions.length}",
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: restartQuiz,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                    backgroundColor: const Color(0xFF3F51B5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Ulangi",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); 
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Percakapan()));
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    backgroundColor: Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Kembali",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final question = questions[currentIndex];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Progress bar
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: LinearProgressIndicator(
                    value: (currentIndex + 1) / questions.length,
                    backgroundColor: Colors.grey[300],
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Color(0xFFFFC107)),
                  ),
                ),
                const SizedBox(height: 10),

                // Maskot + Soal
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Maskot LingTech
                      Image.asset(
                        'assets/yes.png',
                        width: 60,
                        height: 60,
                      ),
                      const SizedBox(width: 12),
                      // Teks Soal
                      Expanded(
                        child: Text(
                          question['soal'],
                          style: GoogleFonts.lexendDeca(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF3F51B5),
                          ),
                          textAlign: TextAlign.left,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Pilihan Jawaban
                Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children:
                      (question['pilihan'] as List<dynamic>).map<Widget>((answer) {
                    Color borderColor = const Color(0xE33F51B5);
                    Color backgroundColor = const Color(0xFFFAFAFA);

                    if (isAnswered) {
                      if (answer == question['jawaban']) {
                        backgroundColor = Colors.green;
                        borderColor = Colors.green;
                      } else if (answer == selectedAnswer &&
                          selectedAnswer != question['jawaban']) {
                        backgroundColor = Colors.red;
                        borderColor = Colors.red;
                      }
                    }

                    return GestureDetector(
                      onTap: isAnswered ? null : () => checkAnswer(answer),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          border: Border.all(color: borderColor),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(answer),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),

            // Feedback Pop-up
            if (isAnswered)
              Positioned.fill(
                child: Stack(
                  children: [
                    Container(
                      color: Colors.black.withOpacity(0.2),
                    ),
                    // Feedback card
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        margin: const EdgeInsets.all(20),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 25),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: selectedAnswer == question['jawaban']
                                ? Colors.green
                                : Colors.red,
                            width: 5,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              selectedAnswer == question['jawaban']
                                  ? "Correct !!"
                                  : "False !!",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: selectedAnswer == question['jawaban']
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Image.network(
                              selectedAnswer == question['jawaban']
                                  ? "assets/oke.png"
                                  : "assets/sedih.png",
                              width: 60,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              question['jawaban'],
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: nextQuestion,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 12),
                                backgroundColor:
                                    selectedAnswer == question['jawaban']
                                        ? const Color(0xFF3F51B5)
                                        : const Color(0xFFFFC107),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: const Text(
                                "Selanjutnya",
                                style: TextStyle(fontSize: 16, color: Colors.white),
                              ),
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
    );
  }
}