import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lingtech/models/soal.dart'; // import model Soal di atas

class ContohSoal extends StatefulWidget {
  const ContohSoal({super.key});

  @override
  State<ContohSoal> createState() => _ContohSoalState();
}

class _ContohSoalState extends State<ContohSoal> {
  List<Soal> soalList = [];
  int currentIndex = 0;
  String? selectedAnswer;
  bool isAnswered = false;

  @override
  void initState() {
    super.initState();
    loadSoal();
  }

  Future<void> loadSoal() async {
    final String response = await rootBundle.loadString('assets/data/soal.json');
    final List<dynamic> data = json.decode(response);
    setState(() {
      soalList = data.map((item) => Soal.fromJson(item)).toList();
    });
  }

  void checkAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
      isAnswered = true;
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentIndex < soalList.length - 1) {
        currentIndex++;
        selectedAnswer = null;
        isAnswered = false;
      } else {
        // Finish / show end
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (soalList.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final soal = soalList[currentIndex];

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
                  child: Row(
                    children: [
                      Image.network("https://storage.googleapis.com/tagjs-prod.appspot.com/v1/W9nGbquR6r/vn2si1tk_expires_30_days.png", width: 40),
                      const SizedBox(width: 10),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: (currentIndex + 1) / soalList.length,
                          backgroundColor: Colors.grey[300],
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFC107)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // Soal
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(soal.image, width: 100, height: 100),
                    const SizedBox(width: 10),
                    Text(
                      soal.question,
                      style: const TextStyle(fontSize: 24, color: Color(0xFF3F51B5), fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                // Jawaban
                Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children: soal.answers.map((answer) {
                    Color borderColor = const Color(0xE33F51B5);
                    Color backgroundColor = const Color(0xFFFAFAFA);

                    if (isAnswered) {
                      if (answer == soal.correctAnswer) {
                        backgroundColor = Colors.green;
                        borderColor = Colors.green;
                      } else if (answer == selectedAnswer && selectedAnswer != soal.correctAnswer) {
                        backgroundColor = Colors.red;
                        borderColor = Colors.red;
                      }
                    }

                    return GestureDetector(
                      onTap: isAnswered ? null : () => checkAnswer(answer),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
            // Hasil
            if (isAnswered)
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: selectedAnswer == soal.correctAnswer ? Colors.green : Colors.red,
                      width: 3,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        selectedAnswer == soal.correctAnswer ? "Correct !!" : "False !!",
                        style: TextStyle(
                          fontSize: 20,
                          color: selectedAnswer == soal.correctAnswer ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Image.network(
                        selectedAnswer == soal.correctAnswer
                            ? "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/W9nGbquR6r/urzwjqje_expires_30_days.png"
                            : "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/W9nGbquR6r/j6whh4jl_expires_30_days.png",
                        width: 50,
                      ),
                      const SizedBox(height: 10),
                      Text(soal.correctAnswer),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: nextQuestion,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedAnswer == soal.correctAnswer
                              ? const Color(0xFF3F51B5)
                              : const Color(0xFFFFC107),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                        ),
                        child: const Text("Selanjutnya"),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
