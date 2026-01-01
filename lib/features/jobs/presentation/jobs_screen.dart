import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class JobsScreen extends StatelessWidget {
  const JobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jobs & Opportunities')),
      body: ListView(
        children: [
          _JobCard(
            title: 'Senior Flutter Developer',
            company: 'Paystack',
            location: 'Lagos (Remote OK)',
            salary: '₦800k - ₦1.5M',
            onTap: () => context.go('/job/1'),
          ),
          _JobCard(
            title: 'Backend Engineer (Node.js)',
            company: 'Flutterwave',
            location: 'Lagos',
            salary: 'Competitive',
            onTap: () => context.go('/job/2'),
          ),
          _JobCard(
            title: 'Mobile Intern',
            company: 'Andela Nigeria',
            location: 'Abuja',
            salary: '₦150k stipend',
            onTap: () => context.go('/job/3'),
          ),
        ],
      ),
    );
  }
}

class _JobCard extends StatelessWidget {
  final String title, company, location, salary;
  final VoidCallback onTap;

  const _JobCard({required this.title, required this.company, required this.location, required this.salary, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(company, style: const TextStyle(fontSize: 16, color: Color(0xFF009951))),
              const SizedBox(height: 4),
              Text(location),
              const SizedBox(height: 8),
              Text(salary, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}