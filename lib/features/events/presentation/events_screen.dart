import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  final List<Map<String, dynamic>> mockEvents = const [
    {
      'id': '1',
      'title': 'Flutter Forward Nigeria 2026',
      'date': 'January 25, 2026',
      'location': 'Lagos (Hybrid)',
      'image': null,
      'attendees': 'Expected 800+',
    },
    {
      'id': '2',
      'title': 'DevFest Lagos 2025',
      'date': 'December 6-7, 2025',
      'location': 'Landmark Centre, Victoria Island',
      'image': null,
      'attendees': '1,500+ registered',
    },
    {
      'id': '3',
      'title': 'Women Techmakers Abuja',
      'date': 'March 8, 2026',
      'location': 'Abuja',
      'image': null,
      'attendees': 'Women in tech focus',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tech Events'),
        backgroundColor: const Color(0xFF009951),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF009951),
        onPressed: () {
          // Future: Create event
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Create event coming soon!')));
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: mockEvents.length,
        itemBuilder: (context, index) {
          final event = mockEvents[index];
          return Card(
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.only(bottom: 16),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => context.push('/event/${event['id']}'),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: const Color(0xFF009951).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.event, size: 40, color: Color(0xFF009951)),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event['title'],
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                              const SizedBox(width: 6),
                              Text(event['date'], style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.location_on, size: 16, color: Colors.grey),
                              const SizedBox(width: 6),
                              Text(event['location'], style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            event['attendees'],
                            style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF009951)),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}