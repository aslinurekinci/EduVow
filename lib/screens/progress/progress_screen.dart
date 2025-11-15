import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/progress_provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/common/loading_indicator.dart';
import '../../widgets/common/empty_state.dart';
import '../courses/course_detail_screen.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});
  
  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final progressProvider = Provider.of<ProgressProvider>(context, listen: false);
      
      if (authProvider.user != null) {
        progressProvider.loadAllProgress(authProvider.user!.id);
      }
    });
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('İlerleme'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Devam Edenler'),
            Tab(text: 'Tamamlananlar'),
          ],
        ),
      ),
      body: Consumer2<AuthProvider, ProgressProvider>(
        builder: (context, authProvider, progressProvider, _) {
          if (authProvider.user == null) {
            return const EmptyState(
              message: 'Giriş yapmanız gerekiyor',
              icon: Icons.person_outline,
            );
          }
          
          if (progressProvider.isLoading) {
            return const LoadingIndicator();
          }
          
          return TabBarView(
            controller: _tabController,
            children: [
              // In Progress Tab
              _buildProgressList(
                progressProvider.inProgressCourses,
                progressProvider,
                authProvider.user!.id,
              ),
              // Completed Tab
              _buildProgressList(
                progressProvider.completedCourses,
                progressProvider,
                authProvider.user!.id,
              ),
            ],
          );
        },
      ),
    );
  }
  
  Widget _buildProgressList(
    List progressList,
    ProgressProvider progressProvider,
    String userId,
  ) {
    if (progressList.isEmpty) {
      return const EmptyState(
        message: 'Henüz ilerleme kaydı bulunmuyor',
        icon: Icons.track_changes_outlined,
      );
    }
    
    return RefreshIndicator(
      onRefresh: () => progressProvider.loadAllProgress(userId),
      child: ListView.builder(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        itemCount: progressList.length,
        itemBuilder: (context, index) {
          final progress = progressList[index];
          return _ProgressCard(
            progress: progress,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CourseDetailScreen(
                    courseId: progress.courseId,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final dynamic progress; // UserProgress
  final VoidCallback onTap;
  
  const _ProgressCard({
    required this.progress,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      progress.courseTitle,
                      style: AppTheme.subtitleTextStyle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (progress.isCompleted)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.paddingSmall,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.successColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusSmall,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.check_circle,
                            size: 16,
                            color: AppTheme.successColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Tamamlandı',
                            style: AppTheme.captionTextStyle.copyWith(
                              color: AppTheme.successColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingMedium),
              // Progress Bar
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'İlerleme',
                        style: AppTheme.bodySmallTextStyle,
                      ),
                      Text(
                        Helpers.formatProgressPercentage(
                          progress.progressPercentage,
                        ),
                        style: AppTheme.bodySmallTextStyle.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  LinearProgressIndicator(
                    value: progress.progressPercentage,
                    backgroundColor: AppTheme.grayLight,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    '${progress.completedLessons} / ${progress.totalLessons} ders tamamlandı',
                    style: AppTheme.captionTextStyle,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

