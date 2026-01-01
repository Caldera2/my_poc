import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_poc/shared/widgets/custom_text_field.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _universityCtrl = TextEditingController();
  final _skillsCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();

  final List<String> _skills = [];

  void _addSkill() {
    if (_skillsCtrl.text.isNotEmpty) {
      setState(() {
        _skills.add(_skillsCtrl.text.trim());
        _skillsCtrl.clear();
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // TODO: Save to Firestore (users collection)
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Your Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Color(0xFF009951),
                  child: Icon(Icons.person, size: 70, color: Colors.white),
                ),
              ),
              const SizedBox(height: 30),
              const Text('Let\'s get to know you', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              CustomTextField(controller: _nameCtrl, label: 'Full Name', validator: (v) => v!.isEmpty ? 'Required' : null),
              const SizedBox(height: 16),
              CustomTextField(controller: _universityCtrl, label: 'University / Institution', hint: 'e.g., University of Lagos'),
              const SizedBox(height: 16),
              CustomTextField(controller: _locationCtrl, label: 'Location in Nigeria', hint: 'e.g., Lagos, Abuja, Port Harcourt'),
              const SizedBox(height: 16),
              const Text('Skills (Flutter, Dart, Firebase, etc.)', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: CustomTextField(controller: _skillsCtrl, label: 'Add a skill', onSubmitted: (_) => _addSkill())),
                  const SizedBox(width: 10),
                  IconButton(onPressed: _addSkill, icon: const Icon(Icons.add_circle, color: Color(0xFF009951), size: 36)),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: _skills.map((skill) => Chip(
                  label: Text(skill),
                  onDeleted: () => setState(() => _skills.remove(skill)),
                  backgroundColor: const Color(0xFF009951).withOpacity(0.2),
                )).toList(),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF009951)),
                  child: const Text('Continue to POC', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}