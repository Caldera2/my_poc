import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  final List<Map<String, dynamic>> notifications = const [
    {'user': 'Ada Eze', 'action': 'liked your post', 'time': '2 minutes ago', 'icon': Icons.thumb_up},
    {'user': 'Tech Community', 'action': 'New job posted at Flutterwave', 'time': '1 hour ago', 'icon': Icons.work},
    {'user': 'Chidi Okonkwo', 'action': 'commented on your code snippet', 'time': '3 hours ago', 'icon': Icons.comment},
    {'user': 'DevFest Lagos', 'action': 'Event starts tomorrow!', 'time': 'Yesterday', 'icon': Icons.event},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [TextButton(onPressed: () {}, child: const Text('Clear', style: TextStyle(color: Colors.white)))],
      ),
      body: notifications.isEmpty
          ? const Center(child: Text('No new notifications'))
          : ListView.separated(
              itemCount: notifications.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final notif = notifications[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF009951).withOpacity(0.1),
                    child: Icon(notif['icon'], color: const Color(0xFF009951)),
                  ),
                  title: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: notif['user'], style: const TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: ' ${notif['action']}'),
                      ],
                    ),
                  ),
                  subtitle: Text(notif['time']),
                  trailing: const Icon(Icons.more_vert, size: 18),
                  onTap: () {
                    // Navigate to relevant content
                  },
                );
              },
            ),
    );
  }
}