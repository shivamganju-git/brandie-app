import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../widgets/feed_item.dart';
import '../widgets/top_navigation_bar.dart';

class MainFeedScreen extends StatefulWidget {
  const MainFeedScreen({super.key});

  @override
  State<MainFeedScreen> createState() => _MainFeedScreenState();
}

class _MainFeedScreenState extends State<MainFeedScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: AppConstants.mockPosts.length,
            itemBuilder: (context, index) {
              return FeedItem(
                key: ValueKey(AppConstants.mockPosts[index]['id']),
                post: AppConstants.mockPosts[index],
                index: index,
                total: AppConstants.mockPosts.length,
              );
            },
          ),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: CustomTopNavigationBar(),
          ),
        ],
      ),
    );
  }
}
