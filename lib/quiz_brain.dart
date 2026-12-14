import 'question.dart';

class QuizBrain {

  // List of Question objects
  final List<Question> _questions = const [
    Question(
      questionText:
      'You can lead a cow down stairs but not up stairs.',
      answer: false,
    ),

    Question(
      questionText:
      'Approximately one quarter of human bones are in the feet.',
      answer: true,
    ),

    Question(
      questionText:
      'A slug\'s blood is green.',
      answer: true,
    ),
  ];

  // Current question number
  int _questionNumber = 0;

  // Score list
  final List<bool> _score = [];

  // Get current question
  String get currentQuestionText {
    if (isFinished) {
      return 'Quiz Completed!';
    }

    return _questions[_questionNumber].questionText;
  }

  // Check if quiz is finished
  bool get isFinished =>
      _questionNumber >= _questions.length;

  // Get total questions
  int get totalQuestions => _questions.length;

  // Calculate correct answers
  int get correctAnswers =>
      _score.where((answer) => answer).length;

  // Get score
  List<bool> get score =>
      List.unmodifiable(_score);

  // Check user's answer
  bool submitAnswer(bool userAnswer) {
    if (isFinished) {
      return false;
    }

    bool correctAnswer =
        _questions[_questionNumber].answer;

    bool isCorrect = userAnswer == correctAnswer;

    _score.add(isCorrect);
    _questionNumber++;

    return isCorrect;
  }

  // Reset quiz
  void reset() {
    _questionNumber = 0;
    _score.clear();
  }
}