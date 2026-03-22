import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../widgets/story_bubble.dart';
import '../widgets/post_card.dart';
import 'messages_screen.dart';
import 'camera_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<StoryModel> _stories;
  late List<PostModel> _posts;

  @override
  void initState() {
    super.initState();
    _stories = mockStories;
    _posts = mockPosts;
  }

  void _onPostUpdate(PostModel updated) {
    setState(() {
      final idx = _posts.indexWhere((p) => p.id == updated.id);
      if (idx != -1) _posts[idx] = updated;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: RefreshIndicator(
        color: Colors.black,
        onRefresh: () async {
          await Future.delayed(const Duration(seconds: 1));
          setState(() {
            _stories = mockStories;
            _posts = mockPosts;
          });
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            // Stories row
            _StoriesRow(stories: _stories),
            const Divider(height: 1),
            // Posts
            ..._posts.map(
              (post) => PostCard(
                post: post,
                onUpdate: _onPostUpdate,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2a/Instagram_logo.svg/800px-Instagram_logo.svg.png',
        height: 30,
        errorBuilder: (_, __, ___) => const Text(
          'Instagram',
          style: TextStyle(
            fontFamily: 'serif',
            fontStyle: FontStyle.italic,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(CupertinoIcons.add_circled, size: 26),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CameraScreen()),
          ),
        ),
        IconButton(
          icon: const Icon(CupertinoIcons.paperplane, size: 26),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MessagesScreen()),
          ),
        ),
      ],
    );
  }
}

class _StoriesRow extends StatelessWidget {
  final List<StoryModel> stories;
  const _StoriesRow({required this.stories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 104,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        scrollDirection: Axis.horizontal,
        itemCount: stories.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundImage: const NetworkImage(
                          'https://i.pravatar.cc/150?img=33',
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: const Color(0xFF0095F6),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(Icons.add,
                              color: Colors.white, size: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Your story',
                    style: TextStyle(fontSize: 11),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            );
          }
          return StoryBubble(story: stories[index - 1]);
        },
      ),
    );
  }
}
