import 'package:flutter/material.dart';

class EditCaptionScreen extends StatefulWidget {
  final String initialCaption;

  const EditCaptionScreen({Key? key, required this.initialCaption}) : super(key: key);

  @override
  State<EditCaptionScreen> createState() => _EditCaptionScreenState();
}

class _EditCaptionScreenState extends State<EditCaptionScreen> {
  late TextEditingController _controller;
  bool _isEdited = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialCaption);
    _controller.addListener(() {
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
                backgroundColor: _isEdited ? const Color(0xFF1CB481) : Colors.grey[300],
                foregroundColor: _isEdited ? Colors.white : Colors.grey[600],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text('Save'),
            ),
          ),
        ],
      ),
      body: Padding(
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
    );
  }
}
