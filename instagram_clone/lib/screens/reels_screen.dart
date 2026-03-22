import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../data/mock_data.dart' show mockReels, mockPosts;
import '../models/models.dart';
import 'comments_screen.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  late List<ReelModel> _reels;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _reels = mockReels;
  }

  String _formatCount(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Reels',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.camera, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        onPageChanged: (i) => setState(() => _currentIndex = i),
        itemCount: _reels.length,
        itemBuilder: (ctx, i) => _ReelItem(
          reel: _reels[i],
          isActive: i == _currentIndex,
          formatCount: _formatCount,
          onLike: () => setState(() {
            _reels[i].isLiked = !_reels[i].isLiked;
            _reels[i].likes += _reels[i].isLiked ? 1 : -1;
          }),
        ),
      ),
    );
  }
}

class _ReelItem extends StatefulWidget {
  final ReelModel reel;
  final bool isActive;
  final String Function(int) formatCount;
  final VoidCallback onLike;

  const _ReelItem({
    required this.reel,
    required this.isActive,
    required this.formatCount,
    required this.onLike,
  });

  @override
  State<_ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<_ReelItem> {
  bool _muted = false;

  @override
  Widget build(BuildContext context) {
    final reel = widget.reel;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Thumbnail as background
        Image.network(
          reel.thumbnail,
          fit: BoxFit.cover,
          loadingBuilder: (ctx, child, progress) {
            if (progress == null) return child;
            return Container(color: Colors.grey[900]);
          },
        ),
        // Gradient overlay
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.transparent,
                Colors.black54,
              ],
              stops: [0, 0.5, 1],
            ),
          ),
        ),
        // Play indicator in center
        if (widget.isActive)
          Center(
            child: Icon(
              CupertinoIcons.play_circle_fill,
              color: Colors.white.withOpacity(0.3),
              size: 80,
            ),
          ),
        // Right side actions
        Positioned(
          right: 12,
          bottom: 120,
          child: Column(
            children: [
              _ReelAction(
                icon: reel.isLiked
                    ? CupertinoIcons.heart_fill
                    : CupertinoIcons.heart,
                label: widget.formatCount(reel.likes),
                color: reel.isLiked ? Colors.red : Colors.white,
                onTap: widget.onLike,
              ),
              const SizedBox(height: 20),
              _ReelAction(
                icon: CupertinoIcons.chat_bubble,
                label: widget.formatCount(reel.comments),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CommentsScreen(post: mockPosts.first),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _ReelAction(
                icon: CupertinoIcons.paperplane,
                label: 'Share',
                onTap: () {},
              ),
              const SizedBox(height: 20),
              _ReelAction(
                icon: Icons.more_horiz,
                label: '',
                onTap: () {},
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    image: DecorationImage(
                      image: NetworkImage(reel.thumbnail),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Bottom info
        Positioned(
          left: 12,
          right: 70,
          bottom: MediaQuery.of(context).padding.bottom + 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundImage: NetworkImage(reel.user.profilePic),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    reel.user.username,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  if (reel.user.isVerified) ...[
                    const SizedBox(width: 4),
                    const Icon(Icons.verified,
                        color: Color(0xFF0095F6), size: 13),
                  ],
                  const SizedBox(width: 10),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white70),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Follow',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                reel.caption,
                style: const TextStyle(color: Colors.white, fontSize: 13),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.music_note, color: Colors.white, size: 14),
                  const SizedBox(width: 4),
                  const Text(
                    'Original Audio · ',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  Text(
                    reel.user.username,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Mute button
        Positioned(
          right: 12,
          top: MediaQuery.of(context).padding.top + 60,
          child: GestureDetector(
            onTap: () => setState(() => _muted = !_muted),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.black38,
                shape: BoxShape.circle,
              ),
              child: Icon(
                _muted ? Icons.volume_off : Icons.volume_up,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ReelAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ReelAction({
    required this.icon,
    required this.label,
    this.color = Colors.white,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          if (label.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ],
      ),
    );
  }
}