import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_poc/shared/widgets/code_snippet_widget.dart';

class PostCard extends StatelessWidget {
  final String username;
  final String timeAgo;
  final String content;
  final String? codeSnippet;
  final int likes;
  final int comments;

  const PostCard({
    super.key,
    required this.username,
    required this.timeAgo,
    required this.content,
    this.codeSnippet,
    required this.likes,
    required this.comments,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: const CircleAvatar(backgroundColor: Colors.grey),
              title: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(timeAgo),
              onTap: () => context.push('/profile'), // Other user's profile
            ),
            Text(content),
            if (codeSnippet != null) ...[
              const SizedBox(height: 10),
              CodeSnippetWidget(code: codeSnippet!),
            ],
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [const Icon(Icons.thumb_up_outlined), const SizedBox(width: 4), Text('$likes')]),
                Row(children: [const Icon(Icons.comment_outlined), const SizedBox(width: 4), Text('$comments')]),
                const Icon(Icons.share),
              ],
            ),
          ],
        ),
      ),
    );
  }
}