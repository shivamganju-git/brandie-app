import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../widgets/feed_item.dart';

class MainFeedScreen extends StatefulWidget {
  const MainFeedScreen({Key? key}) : super(key: key);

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
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: AppConstants.mockPosts.length,
        itemBuilder: (context, index) {
          return FeedItem(
            // Use a unique key to force widget rebuild when scrolling to a new video
            key: ValueKey(AppConstants.mockPosts[index]['id']),
            post: AppConstants.mockPosts[index],
          );
        },
      ),
    );
  }
}
