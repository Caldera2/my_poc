import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForumScreen extends StatelessWidget {
  const ForumScreen({super.key});

  final List<Map<String, String>> threads = const [
    {'title': 'Best way to implement authentication in Flutter 2025?', 'answers': '24', 'views': '1.2k'},
    {'title': 'Anyone using Supabase instead of Firebase?', 'answers': '18', 'views': '890'},
    {'title': 'How to get remote Flutter jobs in Nigeria?', 'answers': '42', 'views': '3.5k'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forum')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/forum/ask'), // Future route
        child: const Icon(Icons.question_answer),
      ),
      body: ListView.builder(
        itemCount: threads.length,
        itemBuilder: (context, index) {
          final t = threads[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              onTap: () => context.go('/thread/${index + 1}'),
              title: Text(t['title']!, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Row(
                children: [
                  Text('${t['answers']} answers'),
                  const Text(' • '),
                  Text('${t['views']} views'),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          );
        },
      ),
    );
  }
}