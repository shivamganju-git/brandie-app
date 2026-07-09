import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../screens/edit_caption_screen.dart';

class CaptionSection extends StatelessWidget {
  final String caption;
  final String? songName;
  final String? artistName;

  const CaptionSection({
    super.key,
    required this.caption,
    this.songName,
    this.artistName,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0x63313131),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.music_note, color: Colors.white, size: 16),
                const SizedBox(width: 8),
                Text(
                  'Recommended: $songName by $artistName',
                  style: const TextStyle(
                    color: Colors.white, 
                    fontSize: 12,
                    fontFamily: 'Oriflame Sans 2.0',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onLongPress: () {
              Clipboard.setData(ClipboardData(text: caption));
              HapticFeedback.mediumImpact();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Caption copied to clipboard!',
                    style: TextStyle(fontFamily: 'Oriflame Sans 2.0', color: Colors.white),
                  ),
                  backgroundColor: Color(0xFF313131),
                  behavior: SnackBarBehavior.floating,
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 7, 8, 7),
              decoration: BoxDecoration(
                color: const Color(0x63313131),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Builder(
                  builder: (context) {
                    final splitIndex = caption.indexOf('Use my referral code:');
                    if (splitIndex != -1) {
                      return RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontFamily: 'Oriflame Sans 2.0',
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            color: Colors.white,
                            height: 1.0,
                          ),
                          children: [
                            TextSpan(text: caption.substring(0, splitIndex)),
                            TextSpan(
                              text: caption.substring(splitIndex),
                              style: const TextStyle(fontStyle: FontStyle.italic),
                            ),
                          ],
                        ),
                      );
                    } else {
                      return Text(
                        caption,
                        style: const TextStyle(
                          fontFamily: 'Oriflame Sans 2.0',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Colors.white,
                          height: 1.0,
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const SizedBox(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditCaptionScreen(initialCaption: caption),
                          ),
                        );
                      },
                      child: Container(
                        width: 98,
                        height: 21,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Image.asset('assets/icons/Edit.png', width: 14, height: 14, fit: BoxFit.contain),
                            const SizedBox(width: 2),
                            const Text(
                              'Edit Caption', 
                              style: TextStyle(
                                fontFamily: 'Oriflame Sans 2.0',
                                color: Colors.white, 
                                fontSize: 14, 
                                fontWeight: FontWeight.w700,
                                height: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ),
        ],
      ),
    );
  }
}
