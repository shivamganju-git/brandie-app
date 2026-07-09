import 'package:flutter/material.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _startLoadingAnimation();
  }

  void _startLoadingAnimation() async {
    for (int i = 0; i <= 4; i++) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          _currentStep = i;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'ORIFLAME\nSWEDEN',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Building personalised\nSmart Posts for you!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 40),
            _buildChecklistItem('Preparing popular\ncontent for you', 1),
            _buildChecklistItem('Crafting a caption to\nboost engagement', 2),
            _buildChecklistItem('Adding your personal\nreferral link and code', 3),
            _buildChecklistItem('Finding trending songs on\nother social media', 4),
            const SizedBox(height: 20),
            if (_currentStep == 4)
              const Text(
                'All set! Get ready to share...',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildChecklistItem(String text, int stepNumber) {
    bool isCompleted = _currentStep >= stepNumber;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 40.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isCompleted ? const Color(0xFF1CB481) : Colors.grey,
                width: 2,
              ),
              color: isCompleted ? const Color(0xFF1CB481) : Colors.transparent,
            ),
            child: Icon(
              Icons.check,
              size: 16,
              color: isCompleted ? Colors.white : Colors.transparent,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: isCompleted ? Colors.black : Colors.grey,
                fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
