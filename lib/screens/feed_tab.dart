import 'package:flutter/material.dart';
import '../core/crop_rects.dart';
import '../widgets/post_item.dart';
import '../widgets/story_items.dart';
import '../widgets/whats_on_your_mind.dart';

class FeedTab extends StatelessWidget {
  const FeedTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const WhatsOnYourMind(),
        const Divider(height: 1),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: const [
              CreateStoryItem(),
              StoryItem(rect: Crops.story2),
              StoryItem(rect: Crops.story3),
              StoryItem(rect: Crops.story4),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Divider(height: 1),
        const PostItem(),
        const Divider(height: 1),
        const PostItem(),
      ],
    );
  }
}