import 'package:flutter/material.dart';
import 'package:my_poc/core/theme/colors.dart';

class CommentCard extends StatelessWidget {
  final String username;
  final String content;
  final String timeAgo;
  final bool isBestAnswer;

  const CommentCard({
    super.key,
    required this.username,
    required this.content,
    required this.timeAgo,
    this.isBestAnswer = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.primaryGreen,
                  child: Text(username[0], style: const TextStyle(color: Colors.white)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                if (isBestAnswer)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(12)),
                    child: const Text('Best Answer', style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                Text(timeAgo, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 12),
            Text(content),
            const SizedBox(height: 8),
            Row(
              children: [
                ReactionButton(icon: Icons.thumb_up_outlined, label: 'Helpful', count: 12),
                const SizedBox(width: 20),
                ReactionButton(icon: Icons.reply, label: 'Reply', count: 3),
              ],
            ),
          ],
        ),
      ),
    );
  }
}