import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            Icon(Icons.rocket_launch_outlined, color: Colors.white, size: 28),
            Icon(Icons.search, color: Colors.white, size: 28),
            Icon(Icons.home_outlined, color: Colors.white, size: 28),
            FaIcon(FontAwesomeIcons.comment, color: Colors.white, size: 24),
            Icon(Icons.person_outline, color: Colors.white, size: 28),
          ],
        ),
      ),
    );
  }
}
