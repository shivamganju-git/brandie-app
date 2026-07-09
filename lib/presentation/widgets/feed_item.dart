import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'top_navigation_bar.dart';
import 'bottom_navigation_bar.dart';
import 'product_card.dart';
import 'caption_section.dart';
import 'share_buttons.dart';

class FeedItem extends StatelessWidget {
  final Map<String, dynamic> post;

  const FeedItem({Key? key, required this.post}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background Image/Video (Mocked with Image for now)
        CachedNetworkImage(
          imageUrl: post['videoUrl'],
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(color: Colors.grey[900]),
          errorWidget: (context, url, error) => Container(color: Colors.grey[900]),
        ),
        
        // Gradient overlay for better text readability
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.4),
                Colors.transparent,
                Colors.transparent,
                Colors.black.withOpacity(0.8),
              ],
              stops: const [0.0, 0.2, 0.5, 1.0],
            ),
          ),
        ),

        // SafeArea content
        SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Bar
              const CustomTopNavigationBar(),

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
        
        // Absolute positioned elements like User info
        Positioned(
          top: 180, // Adjust based on TopNavigationBar height
          left: 16,
          child: Row(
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
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.pinkAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.auto_awesome, color: Colors.white, size: 12),
                        SizedBox(width: 4),
                        Text('Ready to share', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    post['title'],
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ],
              )
            ],
          ),
        ),
        
        // Absolute positioned right dots
        Positioned(
          right: 16,
          top: MediaQuery.of(context).size.height / 2,
          child: Column(
            children: [
              Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
              const SizedBox(height: 8),
              Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
              const SizedBox(height: 8),
              Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
            ],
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
    );
  }
}
