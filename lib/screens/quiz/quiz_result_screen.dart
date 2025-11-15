import 'package:flutter/material.dart';
import '../../models/quiz_model.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../widgets/common/custom_button.dart';

class QuizResultScreen extends StatelessWidget {
  final QuizModel quiz;
  final int score;
  final int correctAnswers;
  final int totalQuestions;
  final bool passed;
  
  const QuizResultScreen({
    super.key,
    required this.quiz,
    required this.score,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.passed,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Sonucu'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingXLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            // Result Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: passed
                    ? AppTheme.successColor.withOpacity(0.1)
                    : AppTheme.errorColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                passed ? Icons.check_circle : Icons.cancel,
                size: 80,
                color: passed ? AppTheme.successColor : AppTheme.errorColor,
              ),
            ),
            const SizedBox(height: AppConstants.paddingXLarge),
            // Result Text
            Text(
              passed ? 'Tebrikler!' : 'Tekrar Deneyin',
              style: AppTheme.titleTextStyle.copyWith(
                fontSize: 32,
                color: passed ? AppTheme.successColor : AppTheme.errorColor,
              ),
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              passed
                  ? 'Quiz\'i başarıyla tamamladınız!'
                  : 'Quiz\'i geçmek için en az %${quiz.passingScore} doğru cevap gerekiyor.',
              style: AppTheme.bodyLargeTextStyle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.paddingXLarge),
            // Score Card
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingXLarge),
              decoration: BoxDecoration(
                color: AppTheme.grayLight,
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              ),
              child: Column(
                children: [
                  Text(
                    'Puanınız',
                    style: AppTheme.bodyMediumTextStyle.copyWith(
                      color: AppTheme.grayDark,
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    '$score%',
                    style: AppTheme.titleTextStyle.copyWith(
                      fontSize: 48,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingLarge),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem(
                        label: 'Doğru',
                        value: '$correctAnswers',
                        color: AppTheme.successColor,
                      ),
                      _StatItem(
                        label: 'Yanlış',
                        value: '${totalQuestions - correctAnswers}',
                        color: AppTheme.errorColor,
                      ),
                      _StatItem(
                        label: 'Toplam',
                        value: '$totalQuestions',
                        color: AppTheme.primaryColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.paddingXLarge),
            // Actions
            CustomButton(
              text: 'Tamam',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            if (!passed) ...[
              const SizedBox(height: AppConstants.paddingMedium),
              CustomButton(
                text: 'Tekrar Dene',
                isOutlined: true,
                onPressed: () {
                  Navigator.pop(context);
                  // Navigate back to quiz
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  
  const _StatItem({
    required this.label,
    required this.value,
    required this.color,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTheme.subtitleTextStyle.copyWith(
            color: color,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTheme.captionTextStyle,
        ),
      ],
    );
  }
}

