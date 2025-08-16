import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/settings_controller.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsController>();
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).primaryColor),
            child: Text(
              'Notes Reminder',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          SwitchListTile(
            title: Text(settings.isDark ? 'الوضع الليلي' : 'الوضع النهاري'),
            value: settings.isDark,
            onChanged: (_) => settings.toggleTheme(),
          ),
          ListTile(
            title: Text('تبديل اللغة'),
            onTap: () => settings.toggleLanguage(),
          ),
          SwitchListTile(
            title: Text('الإشعارات'),
            value: settings.notificationsEnabled,
            onChanged: (_) => settings.toggleNotifications(),
          ),
          ListTile(
            title: Text('حول'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Notes Reminder',
                applicationVersion: '1.0.0',
                children: [
                  Text('تطبيق لإدارة الملاحظات مع التذكيرات والدعم للوسائط.'),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
