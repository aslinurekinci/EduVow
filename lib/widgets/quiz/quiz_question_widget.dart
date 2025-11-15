import 'package:flutter/material.dart';
import '../../models/quiz_model.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';

class QuizQuestionWidget extends StatefulWidget {
  final QuizQuestion question;
  final int questionNumber;
  final int totalQuestions;
  final Function(int)? onAnswerSelected;
  final int? selectedAnswerIndex;
  
  const QuizQuestionWidget({
    super.key,
    required this.question,
    required this.questionNumber,
    required this.totalQuestions,
    this.onAnswerSelected,
    this.selectedAnswerIndex,
  });
  
  @override
  State<QuizQuestionWidget> createState() => _QuizQuestionWidgetState();
}

class _QuizQuestionWidgetState extends State<QuizQuestionWidget> {
  int? _selectedIndex;
  bool _showResult = false;
  
  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedAnswerIndex;
  }
  
  @override
  void didUpdateWidget(QuizQuestionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedAnswerIndex != oldWidget.selectedAnswerIndex) {
      _selectedIndex = widget.selectedAnswerIndex;
      _showResult = widget.selectedAnswerIndex != null;
    }
  }
  
  void _handleAnswerTap(int index) {
    if (_showResult) return;
    
    setState(() {
      _selectedIndex = index;
      _showResult = true;
    });
    
    widget.onAnswerSelected?.call(index);
  }
  
  Color _getOptionColor(int index) {
    if (!_showResult || _selectedIndex != index) {
      return _selectedIndex == index
          ? AppTheme.primaryColor.withOpacity(0.2)
          : AppTheme.grayLight;
    }
    
    if (index == widget.question.correctAnswerIndex) {
      return AppTheme.successColor.withOpacity(0.2);
    } else if (_selectedIndex == index) {
      return AppTheme.errorColor.withOpacity(0.2);
    }
    
    return AppTheme.grayLight;
  }
  
  Color _getBorderColor(int index) {
    if (!_showResult || _selectedIndex != index) {
      return _selectedIndex == index
          ? AppTheme.primaryColor
          : AppTheme.grayMedium;
    }
    
    if (index == widget.question.correctAnswerIndex) {
      return AppTheme.successColor;
    } else if (_selectedIndex == index) {
      return AppTheme.errorColor;
    }
    
    return AppTheme.grayMedium;
  }
  
  Widget? _getOptionIcon(int index) {
    if (!_showResult) {
      return _selectedIndex == index
          ? const Icon(Icons.radio_button_checked, color: AppTheme.primaryColor)
          : null;
    }
    
    if (index == widget.question.correctAnswerIndex) {
      return const Icon(Icons.check_circle, color: AppTheme.successColor);
    } else if (_selectedIndex == index) {
      return const Icon(Icons.cancel, color: AppTheme.errorColor);
    }
    
    return null;
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Question Header
        Container(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          child: Row(
            children: [
              Text(
                'Soru ${widget.questionNumber}/${widget.totalQuestions}',
                style: AppTheme.bodyMediumTextStyle.copyWith(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConstants.paddingLarge),
        // Question Text
        Text(
          widget.question.question,
          style: AppTheme.subtitleTextStyle,
        ),
        const SizedBox(height: AppConstants.paddingLarge),
        // Options
        ...widget.question.options.asMap().entries.map((entry) {
          final index = entry.key;
          final option = entry.value;
          
          return Padding(
            padding: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
            child: InkWell(
              onTap: () => _handleAnswerTap(index),
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              child: Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                decoration: BoxDecoration(
                  color: _getOptionColor(index),
                  border: Border.all(
                    color: _getBorderColor(index),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                ),
                child: Row(
                  children: [
                    _getOptionIcon(index) ??
                        const Icon(
                          Icons.radio_button_unchecked,
                          color: AppTheme.grayDark,
                        ),
                    const SizedBox(width: AppConstants.paddingMedium),
                    Expanded(
                      child: Text(
                        option,
                        style: AppTheme.bodyLargeTextStyle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        // Explanation (if shown result)
        if (_showResult && widget.question.explanation != null) ...[
          const SizedBox(height: AppConstants.paddingLarge),
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            decoration: BoxDecoration(
              color: AppTheme.grayLight,
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(width: AppConstants.paddingSmall),
                Expanded(
                  child: Text(
                    widget.question.explanation!,
                    style: AppTheme.bodyMediumTextStyle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

