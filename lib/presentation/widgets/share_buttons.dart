import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'loading_overlay.dart';

class ShareButtons extends StatelessWidget {
  const ShareButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        children: [
          const Text('Quick share to:', style: TextStyle(
            color: Colors.white, 
            fontSize: 12, 
            fontWeight: FontWeight.bold,
            fontFamily: 'Oriflame Sans 2.0',
          )),
          const SizedBox(width: 28),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                height: 32,
                child: Row(
                  children: [
                    _buildShareImage(context, 'assets/images/instagram.png'),
                    _buildShareImage(context, 'assets/images/instagram.png', borderColor: const Color(0xFFFF64EE)),
                    _buildShareImage(context, 'assets/images/facebook.png'),
                    _buildShareImage(context, 'assets/images/facebook.png', borderColor: const Color(0xFF75A5FF)),
                    _buildShareImage(context, 'assets/images/image.png'),
                    _buildShareImage(context, 'assets/images/tiktok.png'),
                    _buildShareImage(context, 'assets/images/whatsapp.png'),
                    _buildShareImage(context, 'assets/images/beta.png'),
                    _buildShareImage(context, 'assets/images/telegram.png'),
                    _buildShareImage(context, 'assets/icons/vect.svg'),
                    _buildShareImage(context, 'assets/images/tele.png', isLast: true),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShareImage(BuildContext context, String assetPath, {bool isLast = false, Color? borderColor}) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const LoadingOverlay(),
        );
      },
      child: Container(
        margin: EdgeInsets.only(right: isLast ? 0.0 : 16.0),
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0x40FEFEFE),
          shape: BoxShape.circle,
          border: borderColor != null ? Border.all(color: borderColor, width: 1.71) : null,
        ),
        child: Center(
          child: ClipOval(
            child: assetPath.endsWith('.svg')
                ? SvgPicture.asset(
                    assetPath,
                    width: 21,
                    height: 21,
                    fit: BoxFit.cover,
                  )
                : Image.asset(
                    assetPath,
                    width: 21,
                    height: 21,
                    fit: BoxFit.cover,
                  ),
          ),
        ),
      ),
    );
  }
}
