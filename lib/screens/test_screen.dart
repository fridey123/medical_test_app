import 'package:flutter/material.dart';
import '../models/test_model.dart';
import 'result_screen.dart';
// Экран прохождения тестов
class TestScreen extends StatefulWidget {
  final MedicalTest test;

  const TestScreen({super.key, required this.test});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  int _currentQuestionIndex = 0;
  int _totalScore = 0;
  late List<int?> _answers;

  @override
  void initState() {
    super.initState();
    _answers = List<int?>.filled(widget.test.questions.length, null);
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.test.questions[_currentQuestionIndex];
    final progress = ((_currentQuestionIndex + 1) / widget.test.questions.length) * 100;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.test.title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: progress / 100,
            backgroundColor: Colors.grey.shade300,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Вопрос ${_currentQuestionIndex + 1}/${widget.test.questions.length}',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    question.text,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Expanded(
                    child: ListView.builder(
                      itemCount: question.answers.length,
                      itemBuilder: (context, index) {
                        final answer = question.answers[index];
                        final isSelected = _answers[_currentQuestionIndex] == index;
                        
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          elevation: isSelected ? 4 : 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: isSelected ? Colors.blue : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: ListTile(
                            title: Text(
                              answer.text,
                              style: TextStyle(
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                            trailing: isSelected
                                ? const Icon(Icons.check_circle, color: Colors.blue)
                                : null,
                            onTap: () {
                              setState(() {
                                _answers[_currentQuestionIndex] = index;
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      if (_currentQuestionIndex > 0)
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _previousQuestion,
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('Назад'),
                          ),
                        ),
                      if (_currentQuestionIndex > 0) const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _answers[_currentQuestionIndex] != null
                              ? _nextQuestion
                              : null,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            _currentQuestionIndex == widget.test.questions.length - 1
                                ? 'Завершить'
                                : 'Далее',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _previousQuestion() {
    setState(() {
      _currentQuestionIndex--;
    });
  }

  void _nextQuestion() {
    // Сохраняем баллы
    final selectedAnswerIndex = _answers[_currentQuestionIndex]!;
    final score = widget.test.questions[_currentQuestionIndex].answers[selectedAnswerIndex].score;
    _totalScore += score;

    if (_currentQuestionIndex == widget.test.questions.length - 1) {
      // Завершаем тест
      final result = widget.test.getResult(_totalScore);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            score: _totalScore,
            maxScore: _getMaxScore(),
            result: result,
            testTitle: widget.test.title,
          ),
        ),
      );
    } else {
      setState(() {
        _currentQuestionIndex++;
      });
    }
  }

  int _getMaxScore() {
    int maxScore = 0;
    for (var question in widget.test.questions) {
      int maxAnswerScore = 0;
      for (var answer in question.answers) {
        if (answer.score > maxAnswerScore) {
          maxAnswerScore = answer.score;
        }
      }
      maxScore += maxAnswerScore;
    }
    return maxScore;
  }
}