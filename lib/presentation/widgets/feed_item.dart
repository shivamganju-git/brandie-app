import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'bottom_navigation_bar.dart';
import 'product_card.dart';
import 'caption_section.dart';
import 'share_buttons.dart';
import 'animated_heart_overlay.dart';

class FeedItem extends StatelessWidget {
  final Map<String, dynamic> post;
  final int index;
  final int total;

  const FeedItem({
    super.key,
    required this.post,
    required this.index,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedHeartOverlay(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
                post['videoUrl'],
                fit: BoxFit.cover,
              ),
          // Gradient overlay for better text readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.4),
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.8),
                ],
                stops: const [0.0, 0.2, 0.5, 1.0],
              ),
            ),
          ),


        // Content
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 30 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: child,
              ),
            );
          },
          child: Column(
            children: [
              // Middle & Bottom Content
              Expanded(
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Middle Spacer (User can tap here to play/pause in a real app)
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Empty space on the left to push the right side icons if any
                          const Spacer(),
                          
                          // Right side icons (User Info, Ready to share) - It's placed on the top left in the design
                        ],
                      ),
                    ),

                    // Bottom Content
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // User info overlay (Top left inside the video area)
                        // Let's reposition it here using Transform or just place it in a Stack
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        ),
        
        // Absolute positioned elements like User info and Indicator
        Positioned(
          top: 175, // Safely below the 160px TopNavigationBar
          left: 16,
          right: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: CachedNetworkImageProvider(post['userImage']),
                    radius: 20,
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 115,
                        height: 20,
                        padding: const EdgeInsets.only(top: 4, right: 8, bottom: 4, left: 8),
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage('assets/icons/ready.png'),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/icons/brandie_ai.svg',
                                width: 12,
                                height: 11.17,
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                'Ready to share', 
                                style: TextStyle(
                                  color: Colors.white, 
                                  fontSize: 12, 
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Satoshi',
                                  height: 1.0,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        post['title'],
                        style: const TextStyle(
                          color: Colors.white, 
                          fontSize: 12, 
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Oriflame Sans 2.0',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // 1 of 3 Indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0x63313131),
                  borderRadius: BorderRadius.circular(38),
                ),
                child: Text(
                  '${index + 1} of $total',
                  style: const TextStyle(
                    fontFamily: 'Oriflame Sans 2.0',
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // Carousel Indicator right dots
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              width: 22,
              height: 58,
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0x8F464646), // #4646468F
                borderRadius: BorderRadius.circular(13),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  total,
                  (dotIndex) => Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: index == dotIndex 
                          ? const Color(0xFF73BF98) 
                          : Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        // Bottom section (Product, Caption, Share)
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (post['product'] != null) ProductCard(product: post['product']),
              CaptionSection(
                caption: post['caption'],
                songName: post['songName'],
                artistName: post['artistName'],
              ),
                const ShareButtons(),
                const CustomBottomNavigationBar(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
