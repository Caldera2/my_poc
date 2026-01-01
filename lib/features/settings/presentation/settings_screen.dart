import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_poc/core/services/auth_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                SwitchListTile(
                  title: const Text('Dark Mode'),
                  secondary: const Icon(Icons.dark_mode),
                  value: Theme.of(context).brightness == Brightness.dark,
                  onChanged: (val) {},
                ),
                SwitchListTile(
                  title: const Text('Data Saver Mode'),
                  subtitle: const Text('Reduce image quality on mobile data'),
                  secondary: const Icon(Icons.data_saver_on),
                  value: true,
                  onChanged: (val) {},
                ),
                SwitchListTile(
                  title: const Text('Push Notifications'),
                  secondary: const Icon(Icons.notifications),
                  value: true,
                  onChanged: (val) {},
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.privacy_tip),
                  title: const Text('Privacy Policy'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.description),
                  title: const Text('Terms of Service'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.info),
                  title: const Text('About POC'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => showAboutDialog(
                    context: context,
                    applicationName: 'POC',
                    applicationVersion: '1.0.0',
                    applicationIcon: Image.asset('assets/logo.png', width: 50),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                onPressed: () async {
                  await AuthService.signOut();
                  if (context.mounted) context.go('/login');
                },
                child: const Text('Log Out'),
              ),
            ),
          ),
          const Text('POC v1.0.0 • Built for Nigerian Developers 🇳🇬', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}