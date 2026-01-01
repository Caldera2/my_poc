import 'package:flutter/material.dart';
import 'package:my_poc/shared/widgets/post_card.dart';
import 'package:my_poc/shared/widgets/loading_skeleton.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Feed'), backgroundColor: const Color(0xFF009951)),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF009951),
        onPressed: () => context.push('/create-post'),
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 5,
        itemBuilder: (context, index) {
          return const PostCard(
            username: "Chidi Okonkwo",
            timeAgo: "2 hours ago",
            content: "Just built a Flutter app with Riverpod + Firebase. Anyone facing issues with go_router redirects?",
            codeSnippet: "final router = GoRouter(routes: [...]);",
            likes: 48,
            comments: 12,
          );
        },
      ),
    );
  }
}