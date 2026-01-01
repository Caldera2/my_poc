import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Ada Nwosu'),
              background: Container(color: const Color(0xFF009951).withOpacity(0.8)),
            ),
          ),
        ],
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CircleAvatar(radius: 50, backgroundColor: Colors.grey[300], child: const Icon(Icons.person, size: 60)),
              const SizedBox(height: 16),
              const Text('Senior Flutter Developer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Text('Lagos, Nigeria • Andela', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: const [
                _StatItem(count: '128', label: 'Posts'),
                _StatItem(count: '342', label: 'Followers'),
                _StatItem(count: '89', label: 'Answers'),
              ]),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: () => context.go('/edit-profile'), child: const Text('Edit Profile')),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String count;
  final String label;
  const _StatItem({required this.count, required this.label});
  @override Widget build(BuildContext context) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}