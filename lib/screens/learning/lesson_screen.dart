import 'package:flutter/material.dart';
import '../../models/lesson_model.dart';
import '../../services/course_service.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/learning/video_player_widget.dart';
import '../../widgets/learning/lesson_content.dart';
import '../quiz/quiz_screen.dart';

class LessonScreen extends StatefulWidget {
  final String courseId;
  final String? initialLessonId;
  
  const LessonScreen({
    super.key,
    required this.courseId,
    this.initialLessonId,
  });
  
  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final CourseService _courseService = CourseService();
  List<LessonModel> _lessons = [];
  LessonModel? _currentLesson;
  int _currentIndex = 0;
  bool _isLoading = true;
  
  @override
  void initState() {
    super.initState();
    _loadLessons();
  }
  
  Future<void> _loadLessons() async {
    try {
      setState(() {
        _isLoading = true;
      });
      
      _lessons = await _courseService.getLessons(widget.courseId);
      
      if (_lessons.isNotEmpty) {
        if (widget.initialLessonId != null) {
          final index = _lessons.indexWhere(
            (l) => l.id == widget.initialLessonId,
          );
          _currentIndex = index >= 0 ? index : 0;
        }
        _currentLesson = _lessons[_currentIndex];
      }
      
      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Dersler yüklenemedi: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }
  
  void _navigateToLesson(int index) {
    if (index >= 0 && index < _lessons.length) {
      setState(() {
        _currentIndex = index;
        _currentLesson = _lessons[index];
      });
    }
  }
  
  void _handleLessonComplete() {
    // Mark lesson as complete
    // This will be handled by progress service
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ders tamamlandı!'),
          backgroundColor: AppTheme.successColor,
        ),
      );
      
      // Move to next lesson if available
      if (_currentIndex < _lessons.length - 1) {
        _navigateToLesson(_currentIndex + 1);
      }
    }
  }
  
  void _handleQuizTap() {
    if (_currentLesson != null && _currentLesson!.isQuiz) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => QuizScreen(
            lessonId: _currentLesson!.id,
            courseId: widget.courseId,
          ),
        ),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Ders'),
        ),
        body: const LoadingIndicator(),
      );
    }
    
    if (_lessons.isEmpty || _currentLesson == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Ders'),
        ),
        body: const Center(
          child: Text('Ders bulunamadı'),
        ),
      );
    }
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Ders ${_currentIndex + 1}/${_lessons.length}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              _showLessonsDrawer();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Video Player (if video lesson)
          if (_currentLesson!.isVideo && _currentLesson!.videoUrl != null)
            VideoPlayerWidget(
              videoUrl: _currentLesson!.videoUrl!,
              autoPlay: false,
            ),
          // Lesson Content
          Expanded(
            child: SingleChildScrollView(
              child: LessonContent(
                lesson: _currentLesson!,
                onComplete: _currentLesson!.isQuiz
                    ? _handleQuizTap
                    : _handleLessonComplete,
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
                  onPressed: _currentIndex > 0
                      ? () => _navigateToLesson(_currentIndex - 1)
                      : null,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Önceki'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.grayLight,
                    foregroundColor: AppTheme.textColorDark,
                  ),
                ),
                Text(
                  '${_currentIndex + 1} / ${_lessons.length}',
                  style: AppTheme.bodyMediumTextStyle,
                ),
                ElevatedButton.icon(
                  onPressed: _currentIndex < _lessons.length - 1
                      ? () => _navigateToLesson(_currentIndex + 1)
                      : null,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Sonraki'),
                ),
              ],
            ),
          ),
        ],
      ),
      drawer: _buildLessonsDrawer(),
    );
  }
  
  void _showLessonsDrawer() {
    Scaffold.of(context).openDrawer();
  }
  
  Widget _buildLessonsDrawer() {
    return Drawer(
      child: Column(
        children: [
          AppBar(
            title: const Text('Dersler'),
            automaticallyImplyLeading: false,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _lessons.length,
              itemBuilder: (context, index) {
                final lesson = _lessons[index];
                final isCurrent = index == _currentIndex;
                
                return ListTile(
                  leading: Icon(
                    lesson.isVideo
                        ? Icons.video_library
                        : lesson.isQuiz
                            ? Icons.quiz
                            : Icons.article,
                    color: isCurrent
                        ? AppTheme.primaryColor
                        : AppTheme.grayDark,
                  ),
                  title: Text(
                    lesson.title,
                    style: TextStyle(
                      fontWeight: isCurrent
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: isCurrent
                          ? AppTheme.primaryColor
                          : AppTheme.textColorDark,
                    ),
                  ),
                  subtitle: Text('Ders ${index + 1}'),
                  selected: isCurrent,
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToLesson(index);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

