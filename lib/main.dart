import 'package:flutter/material.dart';
import 'quiz_brain.dart';

void main() {
  runApp(const Quiz());
}

class Quiz extends StatelessWidget {
  const Quiz({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {

  final QuizBrain _quizBrain = QuizBrain();

  // Check answer
  void checkAnswer(bool userAnswer) {
    if (_quizBrain.isFinished) return;

    _quizBrain.submitAnswer(userAnswer);

    setState(() {});
  }

  // Restart quiz
  void restartQuiz() {
    setState(() {
      _quizBrain.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    return _quizBrain.isFinished
        ? buildResultPage()
        : buildQuizPage();
  }

  // Quiz screen
  Widget buildQuizPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [

        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Center(
              child: Text(
                _quizBrain.currentQuestionText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                ),
              ),
            ),
          ),
        ),

        // True button
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.green,
                textStyle: const TextStyle(fontSize: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                checkAnswer(true);
              },
              child: const Text('True'),
            ),
          ),
        ),

        // False button
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.red,
                textStyle: const TextStyle(fontSize: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                checkAnswer(false);
              },
              child: const Text('False'),
            ),
          ),
        ),

        // Score Keeper
        Row(
          children: _quizBrain.score.map((isCorrect) {
            return Icon(
              isCorrect ? Icons.check : Icons.close,
              color: isCorrect ? Colors.green : Colors.red,
            );
          }).toList(),
        ),
      ],
    );
  }

  // Result page
  Widget buildResultPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          const Text(
            'Quiz Completed!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            'Your Score: ${_quizBrain.correctAnswers}'
                ' / ${_quizBrain.totalQuestions}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
            ),
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: restartQuiz,
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }
}