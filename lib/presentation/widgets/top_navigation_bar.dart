import 'package:flutter/material.dart';

class CustomTopNavigationBar extends StatelessWidget {
  const CustomTopNavigationBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Stack(
                    alignment: Alignment.topRight,
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.black54,
                        child: Icon(Icons.psychology, color: Colors.white),
                      ),
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                        child: const Text('AI', style: TextStyle(fontSize: 8, color: Colors.white)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text('Your Assistant', style: TextStyle(fontSize: 10, color: Colors.white)),
                ],
              ),
              const Text(
                'ORIFLAME\nSWEDEN',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  color: Colors.white,
                ),
              ),
              Column(
                children: const [
                  CircleAvatar(
                    backgroundColor: Colors.black54,
                    child: Icon(Icons.camera_alt, color: Colors.white),
                  ),
                  SizedBox(height: 4),
                  Text('Camera', style: TextStyle(fontSize: 10, color: Colors.white)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTabItem('Smart Post', isSelected: true),
              _buildTabItem('Library'),
              _buildTabItem('Communities'),
              _buildTabItem('Share&Win'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, {bool isSelected = false}) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: isSelected ? const Color(0xFF1CB481) : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
        if (isSelected) ...[
          const SizedBox(height: 4),
          Container(
            height: 2,
            width: 20,
            color: const Color(0xFF1CB481),
          ),
        ]
      ],
    );
  }
}
