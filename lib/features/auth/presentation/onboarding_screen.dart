import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> slides = [
    {"title": "Welcome to POC", "desc": "Connect with Nigerian CS graduates & share knowledge"},
    {"title": "Share Code & Ideas", "desc": "Post snippets, ask questions, get answers fast"},
    {"title": "Find Jobs & Events", "desc": "Discover tech opportunities across Nigeria"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: slides.length,
            onPageChanged: (val) => setState(() => _currentPage = val),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.code, size: 120, color: Color(0xFF009951)),
                    SizedBox(height: 40),
                    Text(slides[index]['title']!, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                    SizedBox(height: 20),
                    Text(slides[index]['desc']!, textAlign: TextAlign.center, style: TextStyle(fontSize: 18, color: Colors.grey[700])),
                  ],
                ),
              );
            },
          ),
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(slides.length, (i) => AnimatedContainer(duration: Duration(milliseconds: 300), margin: EdgeInsets.symmetric(horizontal: 4), height: 10, width: _currentPage == i ? 30 : 10, decoration: BoxDecoration(color: _currentPage == i ? Color(0xFF009951) : Colors.grey, borderRadius: BorderRadius.circular(5)))),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    if (_currentPage == slides.length - 1) {
                      context.go('/login');
                    } else {
                      _pageController.nextPage(duration: Duration(milliseconds: 400), curve: Curves.ease);
                    }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF009951), padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15)),
                  child: Text(_currentPage == slides.length - 1 ? 'Get Started' : 'Next', style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}