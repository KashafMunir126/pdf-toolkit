import 'package:flutter/material.dart';
import 'common.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      [Icons.person, 'Account', ink],
      [Icons.account_circle, 'Profile', blue],
      [Icons.palette_outlined, 'Theme', Colors.brown],
      [Icons.notifications_none, 'Notifications', Colors.grey],
      [Icons.lightbulb_outline, 'AI', ink],
    ];
    return Scaffold(
      bottomNavigationBar: const BottomNav(index: 3),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBack(),
              const Heading('Settings'),
              const SizedBox(height: 4),
              const SubText('Manage your app preferences'),
              const SizedBox(height: 20),
              ...items.map((e) => GestureDetector(
                onTap: () => msg(context, '${e[1]} - coming soon'),
                child: Container(
                  width: double.infinity,
                  height: 64,
                  margin: const EdgeInsets.only(bottom: 18),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  color: cream,
                  child: Row(
                    children: [
                      Icon(e[0] as IconData,
                          color: e[2] as Color, size: 30),
                      const SizedBox(width: 16),
                      Text(e[1] as String,
                          style: const TextStyle(
                              fontSize: 20, color: ink)),
                    ],
                  ),
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}