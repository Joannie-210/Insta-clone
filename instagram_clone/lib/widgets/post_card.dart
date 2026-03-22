import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../models/models.dart';
import '../screens/comments_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/post_detail_screen.dart';

class PostCard extends StatefulWidget {
  final PostModel post;
  final void Function(PostModel) onUpdate;

  const PostCard({super.key, required this.post, required this.onUpdate});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard>
    with SingleTickerProviderStateMixin {
  late PostModel _post;
  int _imageIndex = 0;
  late AnimationController _heartController;
  bool _showHeart = false;

  @override
  void initState() {
    super.initState();
    _post = widget.post;
    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
  }

  @override
  void dispose() {
    _heartController.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      _post.isLiked = !_post.isLiked;
      _post.likes += _post.isLiked ? 1 : -1;
    });
    widget.onUpdate(_post);
  }

  void _doubleTapLike() {
    if (!_post.isLiked) _toggleLike();
    setState(() => _showHeart = true);
    _heartController.forward(from: 0).then((_) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) setState(() => _showHeart = false);
      });
    });
  }

  String _formatCount(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(context),
        _buildImageSection(context),
        _buildActions(context),
        _buildLikes(),
        _buildCaption(context),
        _buildCommentsPreview(context),
        _buildTimeAgo(),
        const SizedBox(height: 8),
        const Divider(height: 1),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProfileScreen(user: _post.user),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFF58529),
                    Color(0xFFDD2A7B),
                    Color(0xFF8134AF),
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
              ),
              padding: const EdgeInsets.all(1.5),
              child: CircleAvatar(
                backgroundImage: NetworkImage(_post.user.profilePic),
                radius: 16,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        _post.user.username,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5,
                        ),
                      ),
                      if (_post.user.isVerified) ...[
                        const SizedBox(width: 4),
                        const Icon(Icons.verified,
                            color: Color(0xFF0095F6), size: 13),
                      ],
                    ],
                  ),
                  if (_post.location.isNotEmpty)
                    Text(
                      _post.location,
                      style: const TextStyle(fontSize: 11),
                    ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.more_horiz),
              onPressed: () => _showPostOptions(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context) {
    final images = _post.images;
    return GestureDetector(
      onDoubleTap: _doubleTapLike,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: PageView.builder(
              itemCount: images.length,
              onPageChanged: (i) => setState(() => _imageIndex = i),
              itemBuilder: (context, index) => Image.network(
                images[index],
                fit: BoxFit.cover,
                loadingBuilder: (ctx, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    color: const Color(0xFFF0F0F0),
                    child: const Center(
                      child: CircularProgressIndicator(
                          color: Colors.grey, strokeWidth: 2),
                    ),
                  );
                },
              ),
            ),
          ),
          // Double-tap heart
          if (_showHeart)
            ScaleTransition(
              scale: CurvedAnimation(
                parent: _heartController,
                curve: Curves.elasticOut,
              ),
              child: const Icon(
                Icons.favorite,
                color: Colors.white,
                size: 80,
                shadows: [Shadow(color: Colors.black26, blurRadius: 10)],
              ),
            ),
          // Carousel dots
          if (images.length > 1)
            Positioned(
              bottom: 10,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  images.length,
                  (i) => Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i == _imageIndex
                          ? const Color(0xFF0095F6)
                          : Colors.white.withOpacity(0.6),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          GestureDetector(
            onTap: _toggleLike,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                _post.isLiked ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
                key: ValueKey(_post.isLiked),
                color: _post.isLiked ? Colors.red : Colors.black,
                size: 26,
              ),
            ),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CommentsScreen(post: _post),
              ),
            ),
            child: const Icon(CupertinoIcons.chat_bubble, size: 24),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: () => _showShareSheet(context),
            child: const Icon(CupertinoIcons.paperplane, size: 24),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              setState(() => _post.isBookmarked = !_post.isBookmarked);
            },
            child: Icon(
              _post.isBookmarked
                  ? CupertinoIcons.bookmark_fill
                  : CupertinoIcons.bookmark,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLikes() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        '${_formatCount(_post.likes)} likes',
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
      ),
    );
  }

  Widget _buildCaption(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black, fontSize: 13.5),
          children: [
            TextSpan(
              text: _post.user.username,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const TextSpan(text: ' '),
            TextSpan(text: _post.caption),
          ],
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildCommentsPreview(BuildContext context) {
    if (_post.comments == 0) return const SizedBox.shrink();
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CommentsScreen(post: _post)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        child: Text(
          'View all ${_formatCount(_post.comments)} comments',
          style: const TextStyle(color: Color(0xFF737373), fontSize: 13.5),
        ),
      ),
    );
  }

  Widget _buildTimeAgo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Text(
        _post.timeAgo,
        style: const TextStyle(
          color: Color(0xFF737373),
          fontSize: 11,
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  void _showPostOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            _OptionTile(icon: CupertinoIcons.bookmark, label: 'Save'),
            _OptionTile(icon: CupertinoIcons.person_add, label: 'Follow'),
            _OptionTile(icon: CupertinoIcons.xmark_circle, label: 'Hide'),
            _OptionTile(
                icon: CupertinoIcons.flag,
                label: 'Report',
                isRed: true),
            const Divider(height: 1),
            _OptionTile(icon: CupertinoIcons.xmark, label: 'Cancel'),
          ],
        ),
      ),
    );
  }

  void _showShareSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Share to',
                  style: TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 16)),
              const SizedBox(height: 16),
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 6,
                  itemBuilder: (ctx, i) => Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage:
                              NetworkImage('https://i.pravatar.cc/150?img=${i + 1}'),
                        ),
                        const SizedBox(height: 4),
                        Text('user$i',
                            style: const TextStyle(fontSize: 11)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isRed;

  const _OptionTile(
      {required this.icon, required this.label, this.isRed = false});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: isRed ? Colors.red : null),
      title: Text(label,
          style: TextStyle(color: isRed ? Colors.red : null)),
      onTap: () => Navigator.pop(context),
    );
  }
}
