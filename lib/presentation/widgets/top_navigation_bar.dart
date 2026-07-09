import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../screens/chatbot_screen.dart';

class CustomTopNavigationBar extends StatelessWidget {
  const CustomTopNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 160,
      color: Colors.white,
      child: Stack(
        children: [
          // Assistant Icon & Text
          Positioned(
            top: 48,
            left: 12,
            child: GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChatbotScreen()),
                );
              },
              child: SizedBox(
                width: 85,
                height: 70,
                child: Image.asset(
                  'assets/icons/GI.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          
          // Center Logo
          Positioned(
            top: 62,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/images/ORIFLAME1.png',
                width: 190,
                height: 52,
              ),
            ),
          ),
          
          // Camera Icon & Text
          Positioned(
            top: 53,
            right: 16,
            child: SizedBox(
              width: 80,
              height: 65,
              child: SvgPicture.asset(
                'assets/icons/cameraa.svg',
                width: 80,
                height: 65,
              ),
            ),
          ),
          
          // Bottom Tabs
          Positioned(
            top: 125,
            left: 0,
            right: 0,
            height: 35,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTabItem('Smart Post', isSelected: true),
                  _buildTabItem('Library'),
                  _buildTabItem('Communities'),
                  _buildTabItem('Share&Win'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, {bool isSelected = false}) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
      },
      child: Container(
        height: 21,
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            fontFamily: 'Oriflame Sans 2.0',
            color: isSelected ? const Color(0xFF73BF98) : const Color(0xFF595959),
            fontWeight: FontWeight.w700,
            fontSize: 14,
            height: 1.0,
          ),
        ),
      ),
    );
  }
}
