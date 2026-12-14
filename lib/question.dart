class Question {
  // Private properties
  final String _questionText;
  final bool _answer;

  // Constructor
  const Question({
    required String questionText,
    required bool answer,
  })  : _questionText = questionText,
        _answer = answer;

  // Getters
  String get questionText => _questionText;

  bool get answer => _answer;
}