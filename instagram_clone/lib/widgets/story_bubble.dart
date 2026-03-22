import 'package:flutter/material.dart';
import '../models/models.dart';
import '../screens/story_view_screen.dart';

class StoryBubble extends StatelessWidget {
  final StoryModel story;

  const StoryBubble({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => StoryViewScreen(story: story),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Column(
          children: [
            Container(
              width: 66,
              height: 66,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: story.isSeen
                    ? null
                    : const LinearGradient(
                        colors: [
                          Color(0xFFF58529),
                          Color(0xFFDD2A7B),
                          Color(0xFF8134AF),
                          Color(0xFF515BD4),
                        ],
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                      ),
                color: story.isSeen ? const Color(0xFFDBDBDB) : null,
              ),
              padding: const EdgeInsets.all(2.5),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                padding: const EdgeInsets.all(2),
                child: CircleAvatar(
                  backgroundImage:
                      NetworkImage(story.user.profilePic),
                  radius: 28,
                ),
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: 66,
              child: Text(
                story.user.username,
                style: const TextStyle(fontSize: 11),
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
