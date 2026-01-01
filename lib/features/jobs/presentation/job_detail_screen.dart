import 'package:flutter/material.dart';

class JobDetailScreen extends StatelessWidget {
  final String jobId;
  const JobDetailScreen({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Job Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Senior Flutter Developer', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text('Paystack • Lagos (Remote OK)', style: TextStyle(fontSize: 18, color: Colors.grey)),
            const Chip(label: Text('₦800k - ₦1.5M'), backgroundColor: Color(0xFF009951).withOpacity(0.2)),
            const Divider(height: 40),
            const Text('Requirements', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const BulletPoint('4+ years Flutter experience'),
            const BulletPoint('Strong knowledge of Riverpod/Bloc'),
            const BulletPoint('Published apps on Play Store'),
            const BulletPoint('Experience with payment systems is a plus'),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF009951), padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text('Apply Now', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BulletPoint extends StatelessWidget {
  final String text;
  const BulletPoint(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('• '), Expanded(child: Text(text))]),
  );
}