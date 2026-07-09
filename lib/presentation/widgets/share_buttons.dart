import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ShareButtons extends StatelessWidget {
  const ShareButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        children: [
          const Text('Quick share to:', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(width: 12),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildShareIcon(const FaIcon(FontAwesomeIcons.instagram, color: Colors.white, size: 16), Colors.pink),
                  _buildShareIcon(const FaIcon(FontAwesomeIcons.instagram, color: Colors.white, size: 16), Colors.purple), // Placeholder for stories vs feed
                  _buildShareIcon(const FaIcon(FontAwesomeIcons.facebook, color: Colors.white, size: 16), Colors.blue),
                  _buildShareIcon(const FaIcon(FontAwesomeIcons.facebookMessenger, color: Colors.white, size: 16), Colors.blueAccent),
                  _buildShareIcon(const FaIcon(FontAwesomeIcons.tiktok, color: Colors.black, size: 16), Colors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShareIcon(Widget iconWidget, Color bgColor) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
      ),
      child: iconWidget,
    );
  }
}
