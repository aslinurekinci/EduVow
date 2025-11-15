import 'package:flutter/material.dart';
import '../../models/quiz_model.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/quiz/quiz_question_widget.dart';
import 'quiz_result_screen.dart';

class QuizScreen extends StatefulWidget {
  final String lessonId;
  final String courseId;
  
  const QuizScreen({
    super.key,
    required this.lessonId,
    required this.courseId,
  });
  
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  QuizModel? _quiz;
  bool _isLoading = true;
  int _currentQuestionIndex = 0;
  Map<int, int> _answers = {}; // questionIndex -> selectedAnswerIndex
  
  @override
  void initState() {
    super.initState();
    _loadQuiz();
  }
  
  Future<void> _loadQuiz() async {
    try {
      // Note: In a real app, you'd fetch quiz from Firestore
      // For now, we'll create a mock quiz
      setState(() {
        _isLoading = false;
        // Mock quiz data - in real app, fetch from service
        _quiz = QuizModel(
          id: 'quiz_${widget.lessonId}',
          lessonId: widget.lessonId,
          courseId: widget.courseId,
          title: 'Quiz',
          description: 'Ders sonu quizi',
          questions: [
            QuizQuestion(
              id: 'q1',
              question: 'Flutter hangi programlama dili ile yazılmıştır?',
              options: ['Dart', 'Java', 'Kotlin', 'Swift'],
              correctAnswerIndex: 0,
              explanation: 'Flutter, Google tarafından geliştirilen Dart programlama dili ile yazılmıştır.',
            ),
            QuizQuestion(
              id: 'q2',
              question: 'Flutter\'da widget nedir?',
              options: [
                'Bir UI bileşeni',
                'Bir veri yapısı',
                'Bir fonksiyon',
                'Bir sınıf',
              ],
              correctAnswerIndex: 0,
              explanation: 'Widget, Flutter\'da kullanıcı arayüzünün temel yapı taşıdır.',
            ),
          ],
          passingScore: 70,
          createdAt: DateTime.now(),
        );
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Quiz yüklenemedi: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }
  
  void _handleAnswerSelected(int answerIndex) {
    setState(() {
      _answers[_currentQuestionIndex] = answerIndex;
    });
  }
  
  void _nextQuestion() {
    if (_currentQuestionIndex < (_quiz?.totalQuestions ?? 0) - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      _completeQuiz();
    }
  }
  
  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
    }
  }
  
  void _completeQuiz() {
    if (_quiz == null) return;
    
    int correctAnswers = 0;
    for (int i = 0; i < _quiz!.questions.length; i++) {
      if (_answers[i] == _quiz!.questions[i].correctAnswerIndex) {
        correctAnswers++;
      }
    }
    
    final score = (correctAnswers / _quiz!.totalQuestions * 100).round();
    final passed = score >= _quiz!.passingScore;
    
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => QuizResultScreen(
          quiz: _quiz!,
          score: score,
          correctAnswers: correctAnswers,
          totalQuestions: _quiz!.totalQuestions,
          passed: passed,
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Quiz'),
        ),
        body: const LoadingIndicator(),
      );
    }
    
    if (_quiz == null || _quiz!.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Quiz'),
        ),
        body: const Center(
          child: Text('Quiz bulunamadı'),
        ),
      );
    }
    
    final currentQuestion = _quiz!.questions[_currentQuestionIndex];
    
    return Scaffold(
      appBar: AppBar(
        title: Text(_quiz!.title),
      ),
      body: Column(
        children: [
          // Progress Bar
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            decoration: BoxDecoration(
              color: AppTheme.grayLight,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'İlerleme',
                      style: AppTheme.bodyMediumTextStyle,
                    ),
                    Text(
                      '${_currentQuestionIndex + 1}/${_quiz!.totalQuestions}',
                      style: AppTheme.bodyMediumTextStyle,
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                LinearProgressIndicator(
                  value: (_currentQuestionIndex + 1) / _quiz!.totalQuestions,
                  backgroundColor: AppTheme.grayMedium,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
          ),
          // Question
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: QuizQuestionWidget(
                question: currentQuestion,
                questionNumber: _currentQuestionIndex + 1,
                totalQuestions: _quiz!.totalQuestions,
                onAnswerSelected: _handleAnswerSelected,
                selectedAnswerIndex: _answers[_currentQuestionIndex],
              ),
            ),
          ),
          // Navigation Buttons
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            decoration: BoxDecoration(
              color: AppTheme.backgroundColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: _currentQuestionIndex > 0
                      ? _previousQuestion
                      : null,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Önceki'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.grayLight,
                    foregroundColor: AppTheme.textColorDark,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _answers.containsKey(_currentQuestionIndex)
                      ? _nextQuestion
                      : null,
                  icon: Icon(
                    _currentQuestionIndex < _quiz!.totalQuestions - 1
                        ? Icons.arrow_forward
                        : Icons.check,
                  ),
                  label: Text(
                    _currentQuestionIndex < _quiz!.totalQuestions - 1
                        ? 'Sonraki'
                        : 'Bitir',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

