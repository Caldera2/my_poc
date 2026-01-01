import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_poc/shared/widgets/custom_text_field.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _contentCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  bool _hasCode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Post'),
        actions: [
          TextButton(
            onPressed: () {
              // TODO: Save post to Firestore
              context.pop();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Post shared!')));
            },
            child: const Text('Post', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              controller: _contentCtrl,
              label: 'What\'s on your mind?',
              maxLines: 6,
              hint: 'Share a tip, ask a question, or post code...',
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Text('Include code snippet?', style: TextStyle(fontSize: 16)),
                Switch(value: _hasCode, onChanged: (v) => setState(() => _hasCode = v), activeColor: const Color(0xFF009951)),
              ],
            ),
            if (_hasCode) ...[
              const SizedBox(height: 10),
              CustomTextField(
                controller: _codeCtrl,
                label: 'Code (Dart, Python, etc.)',
                maxLines: 10,
                fontFamily: 'monospace',
                hint: '// Your code here',
              ),
            ],
            const SizedBox(height: 20),
            // Future: Add image upload button
          ],
        ),
      ),
    );
  }
}