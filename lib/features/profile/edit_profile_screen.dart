import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameCtrl = TextEditingController(text: 'Oluwaseun Adebayo');
  final _bioCtrl = TextEditingController(text: 'Flutter Developer | Building impactful apps for Nigeria 🇳🇬 | Open to remote roles');
  final _locationCtrl = TextEditingController(text: 'Lagos, Nigeria');
  final _githubCtrl = TextEditingController(text: 'github.com/oluwaseun');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        actions: [
          TextButton(
            onPressed: () {
              context.pop();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile updated!')));
            },
            child: const Text('Save', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(radius: 60, backgroundImage: NetworkImage('https://via.placeholder.com/150')),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: const Color(0xFF009951),
                      child: IconButton(icon: const Icon(Icons.camera_alt, color: Colors.white), onPressed: () {}),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _locationCtrl, decoration: const InputDecoration(labelText: 'Location', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _bioCtrl, maxLines: 4, decoration: const InputDecoration(labelText: 'Bio', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _githubCtrl, decoration: const InputDecoration(labelText: 'GitHub / LinkedIn', prefixText: 'https://', border: OutlineInputBorder())),
          ],
        ),
      ),
    );
  }
}