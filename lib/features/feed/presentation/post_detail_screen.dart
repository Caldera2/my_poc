import 'package:flutter/material.dart';
import 'package:my_poc/shared/widgets/comment_card.dart';
import 'package:my_poc/shared/widgets/code_snippet_widget.dart';

class PostDetailScreen extends StatelessWidget {
  final String postId;
  const PostDetailScreen({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(radius: 24, backgroundColor: Color(0xFF009951), child: Text('C', style: TextStyle(color: Colors.white))),
          const SizedBox(height: 8),
          const Text('Chidi Okonkwo', style: TextStyle(fontWeight: FontWeight.bold)),
          const Text('3 hours ago • Lagos', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
          const Text(
            'How do you handle state management in large Flutter apps? I\'ve used Provider before, but thinking of migrating to Riverpod. Any success stories from Nigerian teams?',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          const CodeSnippetWidget(code: '''
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(ProviderScope(child: MyApp()));
}
          ''', language: 'dart'),
          const SizedBox(height: 20),
          Row(children: const [Icon(Icons.thumb_up), SizedBox(width: 8), Text('56'), SizedBox(width: 30), Icon(Icons.comment), SizedBox(width: 8), Text('18')]),
          const Divider(height: 40),
          const Text('Comments', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const CommentCard(username: 'Aisha Bello', content: 'Riverpod is the way to go! Much more scalable.', timeAgo: '1 hour ago'),
          const CommentCard(username: 'Tunde Ade', content: 'Bloc is still king in enterprise apps here in Abuja.', timeAgo: '30 min ago'),
        ],
      ),
    );
  }
}