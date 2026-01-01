import 'package:flutter/material.dart';
import 'package:my_poc/shared/widgets/comment_card.dart';

class ForumThreadDetailScreen extends StatelessWidget {
  final String threadId;
  const ForumThreadDetailScreen({super.key, required this.threadId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thread')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Best way to implement authentication in Flutter 2025?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Posted by Emeka Okafor • 2 days ago'),
          const SizedBox(height: 20),
          const Text(
            'With Firebase Auth still dominant, but Supabase and Appwrite gaining ground, what\'s the best choice for a new Nigerian startup?',
            style: TextStyle(fontSize: 16),
          ),
          const Divider(height: 40),
          const Text('24 Answers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const CommentCard(username: 'Fatima Yusuf', content: 'Go with Supabase! Open source, cheaper, and great Postgres integration.', timeAgo: '1 day ago', isBestAnswer: true),
          const CommentCard(username: 'Victor Nwachukwu', content: 'Firebase is still faster to ship. Most Nigerian clients expect it.', timeAgo: '18 hours ago'),
        ],
      ),
    );
  }
}