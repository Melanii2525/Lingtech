class Soal {
  final String question;
  final String image;
  final List<String> answers;
  final String correctAnswer;

  Soal({
    required this.question,
    required this.image,
    required this.answers,
    required this.correctAnswer,
  });

  factory Soal.fromJson(Map<String, dynamic> json) {
    return Soal(
      question: json['question'],
      image: json['image'],
      answers: List<String>.from(json['answers']),
      correctAnswer: json['correctAnswer'],
    );
  }
}
