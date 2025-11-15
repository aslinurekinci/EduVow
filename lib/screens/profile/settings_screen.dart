import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar'),
      ),
      body: ListView(
        children: [
          // Notifications Section
          const Padding(
            padding: EdgeInsets.all(AppConstants.paddingLarge),
            child: Text(
              'Bildirimler',
              style: AppTheme.subtitleTextStyle,
            ),
          ),
          SwitchListTile(
            title: const Text('E-posta Bildirimleri'),
            subtitle: const Text('Yeni eğitimler ve güncellemeler hakkında bilgilendiril'),
            value: true,
            onChanged: (value) {
              // Handle notification settings
            },
          ),
          SwitchListTile(
            title: const Text('Push Bildirimleri'),
            subtitle: const Text('Önemli güncellemeler için bildirim al'),
            value: true,
            onChanged: (value) {
              // Handle push notification settings
            },
          ),
          const Divider(),
          // Language Section
          const Padding(
            padding: EdgeInsets.all(AppConstants.paddingLarge),
            child: Text(
              'Dil',
              style: AppTheme.subtitleTextStyle,
            ),
          ),
          ListTile(
            title: const Text('Dil Seçimi'),
            subtitle: const Text('Türkçe'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Show language selection dialog
            },
          ),
          const Divider(),
          // About Section
          const Padding(
            padding: EdgeInsets.all(AppConstants.paddingLarge),
            child: Text(
              'Hakkında',
              style: AppTheme.subtitleTextStyle,
            ),
          ),
          ListTile(
            title: const Text('Gizlilik Politikası'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to privacy policy
            },
          ),
          ListTile(
            title: const Text('Kullanım Koşulları'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to terms of service
            },
          ),
          ListTile(
            title: const Text('Yardım ve Destek'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to help
            },
          ),
        ],
      ),
    );
  }
}

