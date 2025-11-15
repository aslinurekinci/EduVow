import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../services/demo_data_service.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import 'edit_profile_screen.dart';
import 'settings_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../services/firebase_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          if (authProvider.user == null) {
            return const Center(
              child: Text('Giriş yapmanız gerekiyor'),
            );
          }
          
          final user = authProvider.user!;
          
          return SingleChildScrollView(
            child: Column(
              children: [
                // Profile Header
                Container(
                  padding: const EdgeInsets.all(AppConstants.paddingXLarge),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppTheme.primaryColor,
                        AppTheme.secondaryColor,
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      // Profile Image
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: AppTheme.textColorLight,
                        backgroundImage: user.profileImageUrl != null
                            ? NetworkImage(user.profileImageUrl!)
                            : null,
                        child: user.profileImageUrl == null
                            ? Text(
                                user.firstName[0].toUpperCase(),
                                style: AppTheme.titleTextStyle.copyWith(
                                  color: AppTheme.primaryColor,
                                  fontSize: 36,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),
                      Text(
                        user.fullName,
                        style: AppTheme.titleTextStyle.copyWith(
                          color: AppTheme.textColorLight,
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingSmall),
                      Text(
                        user.email,
                        style: AppTheme.bodyMediumTextStyle.copyWith(
                          color: AppTheme.textColorLight,
                        ),
                      ),
                    ],
                  ),
                ),
                // Menu Items
                _MenuItem(
                  icon: Icons.edit_outlined,
                  title: 'Profili Düzenle',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfileScreen(),
                      ),
                    );
                  },
                ),
                _MenuItem(
                  icon: Icons.settings_outlined,
                  title: 'Ayarlar',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsScreen(),
                      ),
                    );
                  },
                ),
                _MenuItem(
                  icon: Icons.info_outline,
                  title: 'Hakkında',
                  onTap: () {
                    _showAboutDialog(context);
                  },
                ),
                const Divider(),
                _MenuItem(
                  icon: Icons.refresh,
                  title: 'Demo Verileri Yenile',
                  onTap: () {
                    _showRefreshDemoDataDialog(context);
                  },
                ),
                const Divider(),
                _MenuItem(
                  icon: Icons.logout,
                  title: 'Çıkış Yap',
                  iconColor: AppTheme.errorColor,
                  textColor: AppTheme.errorColor,
                  onTap: () {
                    _showLogoutDialog(context, authProvider);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  
  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Çıkış Yap'),
        content: const Text('Çıkış yapmak istediğinize emin misiniz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () async {
              await authProvider.signOut();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                  (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Çıkış Yap'),
          ),
        ],
      ),
    );
  }
  
  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hakkında'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppConstants.appName,
              style: AppTheme.subtitleTextStyle,
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              AppConstants.appTagline,
              style: AppTheme.bodyMediumTextStyle,
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Text(
              'Versiyon: 1.0.0',
              style: AppTheme.captionTextStyle,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }
  
  void _showRefreshDemoDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Demo Verileri Yenile'),
        content: const Text(
          'Tüm demo verileri (kategoriler, eğitimler, dersler) silinip görsellerle birlikte yeniden eklenecek. Devam etmek istiyor musunuz?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              _refreshDemoData(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
            ),
            child: const Text('Yenile'),
          ),
        ],
      ),
    );
  }
  
  Future<void> _refreshDemoData(BuildContext context) async {
    try {
      // Show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(),
        ),
      );
      
      // Delete existing data first
      final firestore = FirebaseService.firestore;
      
      // Delete all courses and their lessons
      final coursesSnapshot = await FirebaseService.coursesCollection.get();
      for (var doc in coursesSnapshot.docs) {
        // Delete lessons subcollection
        final lessonsSnapshot = await doc.reference.collection('lessons').get();
        for (var lessonDoc in lessonsSnapshot.docs) {
          await lessonDoc.reference.delete();
        }
        await doc.reference.delete();
      }
      
      // Delete all categories
      final categoriesSnapshot = await FirebaseService.categoriesCollection.get();
      for (var doc in categoriesSnapshot.docs) {
        await doc.reference.delete();
      }
      
      // Add fresh demo data with images
      await DemoDataService.addDemoData(force: true);
      
      if (context.mounted) {
        Navigator.pop(context); // Close loading
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Demo verileri görsellerle birlikte başarıyla yenilendi!'),
            backgroundColor: AppTheme.successColor,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context); // Close loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Hata: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;
  
  const _MenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.iconColor,
    this.textColor,
  });
  
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: iconColor ?? AppTheme.primaryColor,
      ),
      title: Text(
        title,
        style: AppTheme.bodyLargeTextStyle.copyWith(
          color: textColor,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

