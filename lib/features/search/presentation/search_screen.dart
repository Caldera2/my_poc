import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _hasSearched = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search posts, people, jobs, events...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(icon: const Icon(Icons.clear), onPressed: () => _searchController.clear())
                      : null,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                onSubmitted: (_) => setState(() => _hasSearched = true),
              ),
            ),
            Expanded(
              child: _hasSearched
                  ? const Center(child: Text('Search results will appear here'))
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search, size: 100, color: Colors.grey[400]),
                          const SizedBox(height: 20),
                          Text('Discover Nigerian Tech Talent', style: TextStyle(fontSize: 24, color: Colors.grey[700])),
                          const SizedBox(height: 10),
                          Text('Search for developers, code solutions,\njob opportunities, and events', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[600])),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}