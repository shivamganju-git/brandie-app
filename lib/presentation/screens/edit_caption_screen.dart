import 'package:flutter/material.dart';
import 'dart:async';

class EditCaptionScreen extends StatefulWidget {
  final String initialCaption;

  const EditCaptionScreen({super.key, required this.initialCaption});

  @override
  State<EditCaptionScreen> createState() => _EditCaptionScreenState();
}

class _EditCaptionScreenState extends State<EditCaptionScreen> {
  late TextEditingController _controller;
  bool _isEdited = false;
  bool _isGenerating = false;
  
  int _score = 50;
  String _tip = 'Tip: Add emojis and hashtags to boost reach!';
  Color _scoreColor = Colors.orange;

  void _calculateScore(String text) {
    int score = 50;
    bool hasEmoji = RegExp(r'[\u{1F300}-\u{1F9FF}]|[\u{2600}-\u{26FF}]', unicode: true).hasMatch(text);
    bool hasHashtag = text.contains('#');
    bool hasQuestion = text.contains('?');

    if (text.length > 50) score += 10;
    if (text.length > 100) score += 15;
    if (hasEmoji) score += 15;
    if (hasHashtag) score += 10;
    if (hasQuestion) score += 10;

    score = score.clamp(0, 99);
    
    String tip = '';
    Color color = Colors.orange;

    if (score < 60) {
      tip = 'Tip: Add more detail to your caption!';
      color = Colors.orange;
    } else if (!hasEmoji) {
      tip = 'Tip: Add emojis to catch the eye and boost reach!';
      color = Colors.orange;
    } else if (!hasHashtag) {
      tip = 'Tip: Add hashtags to help people find your post!';
      color = Colors.lightGreen;
    } else if (!hasQuestion) {
      tip = 'Good! Add a question to encourage comments.';
      color = Colors.lightGreen;
    } else {
      tip = '🔥 Highly engaging caption predicted!';
      color = const Color(0xFF73BF98);
    }
    
    setState(() {
      _score = score;
      _tip = tip;
      _scoreColor = color;
    });
  }

  void _rewriteCaptionWithAI() {
    if (_isGenerating) return;
    setState(() => _isGenerating = true);
    
    final String newCaption = "✨ Discover the magic of Giordani Gold! 🌟 This luxurious lipstick doesn't just promise vibrant color, it delivers intense hydration with hyaluronic acid. Perfect for your #LipCareGoals! 💋 Drop a ❤️ if you love this shade! 👇";
    _controller.clear();
    
    int index = 0;
    Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (index < newCaption.length) {
        _controller.text += newCaption[index];
        index++;
      } else {
        timer.cancel();
        setState(() => _isGenerating = false);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialCaption);
    _calculateScore(widget.initialCaption);
    _controller.addListener(() {
      _calculateScore(_controller.text);
      if (_controller.text != widget.initialCaption && !_isEdited) {
        setState(() {
          _isEdited = true;
        });
      } else if (_controller.text == widget.initialCaption && _isEdited) {
        setState(() {
          _isEdited = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Edit Caption', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0, top: 12.0, bottom: 12.0),
            child: ElevatedButton(
              onPressed: _isEdited ? () {
                // Save logic
                Navigator.pop(context);
              } : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7EC086),
                disabledBackgroundColor: const Color(0xFF7EC086).withValues(alpha: 0.4),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(70)),
                elevation: 0,
                minimumSize: const Size(56, 28),
                maximumSize: const Size(56, 28),
                padding: const EdgeInsets.only(top: 3, right: 12, bottom: 3, left: 12),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'Save',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14, 
                  fontWeight: FontWeight.bold, 
                  fontFamily: 'Oriflame Sans 2.0',
                  height: 1.0,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // AI Score UI
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: _scoreColor.withValues(alpha: 0.1),
              border: Border(bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.2))),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.auto_awesome, color: _scoreColor, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          'AI Engagement Score',
                          style: TextStyle(
                            fontFamily: 'Oriflame Sans 2.0',
                            fontWeight: FontWeight.bold,
                            color: _scoreColor,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '$_score/100',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _scoreColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: _score / 100.0,
                    backgroundColor: _scoreColor.withValues(alpha: 0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(_scoreColor),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _tip,
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: Colors.black.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _controller,
                maxLines: null, // Makes it expand as needed
                autofocus: true,
                style: const TextStyle(color: Colors.black, fontSize: 14),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Write a caption...',
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isGenerating ? null : _rewriteCaptionWithAI,
        backgroundColor: const Color(0xFF73BF98),
        icon: _isGenerating 
            ? const SizedBox(
                width: 20, 
                height: 20, 
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
              ) 
            : const Icon(Icons.auto_awesome, color: Colors.white),
        label: Text(
          _isGenerating ? 'Generating...' : 'Rewrite with AI',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: 'Oriflame Sans 2.0',
          ),
        ),
      ),
    );
  }
}
