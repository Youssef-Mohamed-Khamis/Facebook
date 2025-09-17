import 'package:flutter/material.dart';
import 'Story.dart';

class StoryWidget extends StatelessWidget {
  final Story story;

  StoryWidget({required this.story});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12),
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              story.storyImage,
              width: 120,
              height: 250,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 12,
            left: 12,
            child: CircleAvatar(
              backgroundImage: AssetImage(story.profileImage),
              radius: 20,
            ),
          ),
        ],
      ),
    );
  }
}
