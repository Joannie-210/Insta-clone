import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../models/models.dart';
import '../data/mock_data.dart';
import 'edit_profile_screen.dart';
import 'settings_screen.dart';
import 'post_detail_screen.dart';

class ProfileScreen extends StatefulWidget {
  final UserModel user;
  final bool isCurrentUser;

  const ProfileScreen({
    super.key,
    required this.user,
    this.isCurrentUser = false,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isFollowing = false;
  int _gridTab = 0; // 0=grid, 1=reels, 2=tags

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _isFollowing = widget.user.isFollowing;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _formatCount(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(0)}K';
    return n.toString();
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;
    final userPosts = mockPosts
        .where((p) => p.user.id == user.id || widget.isCurrentUser)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context, user),
      body: NestedScrollView(
        headerSliverBuilder: (ctx, innerBoxIsScrolled) => [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(user),
                _buildStats(user),
                _buildBio(user),
                _buildButtons(context, user),
                _buildHighlights(user),
              ],
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(
              TabBar(
                controller: _tabController,
                indicatorColor: Colors.black,
                indicatorWeight: 1.5,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                tabs: const [
                  Tab(icon: Icon(CupertinoIcons.square_grid_3x2)),
                  Tab(icon: Icon(CupertinoIcons.play_rectangle)),
                  Tab(icon: Icon(CupertinoIcons.person_crop_square)),
                ],
                onTap: (i) => setState(() => _gridTab = i),
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _PostsGrid(posts: userPosts),
            _PostsGrid(posts: userPosts.reversed.toList()),
            _PostsGrid(posts: userPosts.take(4).toList()),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, UserModel user) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: widget.isCurrentUser
          ? null
          : IconButton(
              icon: const Icon(CupertinoIcons.chevron_left),
              onPressed: () => Navigator.pop(context),
            ),
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            user.username,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          if (user.isVerified) ...[
            const SizedBox(width: 4),
            const Icon(Icons.verified, color: Color(0xFF0095F6), size: 16),
          ],
        ],
      ),
      actions: widget.isCurrentUser
          ? [
              IconButton(
                icon: const Icon(CupertinoIcons.add_circled, size: 24),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.menu, size: 26),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                ),
              ),
            ]
          : [
              IconButton(
                icon: const Icon(CupertinoIcons.bell, size: 24),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
            ],
    );
  }

  Widget _buildHeader(UserModel user) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          // Profile picture with story ring
          Container(
            width: 88,
            height: 88,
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
            padding: const EdgeInsets.all(2.5),
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              padding: const EdgeInsets.all(2),
              child: CircleAvatar(
                backgroundImage: NetworkImage(user.profilePic),
                radius: 40,
              ),
            ),
          ),
          const SizedBox(width: 28),
          // Stats
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _StatItem(label: 'Posts', value: _formatCount(user.posts)),
                GestureDetector(
                  onTap: () => _showFollowersList(context, 'Followers'),
                  child: _StatItem(
                      label: 'Followers',
                      value: _formatCount(user.followers)),
                ),
                GestureDetector(
                  onTap: () => _showFollowersList(context, 'Following'),
                  child: _StatItem(
                      label: 'Following',
                      value: _formatCount(user.following)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats(UserModel user) => const SizedBox.shrink();

  Widget _buildBio(UserModel user) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            user.fullName,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(user.bio, style: const TextStyle(fontSize: 13.5)),
          const SizedBox(height: 6),
          GestureDetector(
            onTap: () {},
            child: const Text(
              'linktr.ee/profile',
              style: TextStyle(
                color: Color(0xFF00376B),
                fontWeight: FontWeight.w600,
                fontSize: 13.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtons(BuildContext context, UserModel user) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: widget.isCurrentUser
          ? Row(
              children: [
                Expanded(
                  child: _ProfileButton(
                    label: 'Edit profile',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const EditProfileScreen()),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ProfileButton(
                    label: 'Share profile',
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 8),
                _ProfileButton(
                  label: '',
                  icon: CupertinoIcons.person_add,
                  onTap: () {},
                  isSmall: true,
                ),
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isFollowing = !_isFollowing),
                    child: Container(
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _isFollowing
                            ? Colors.white
                            : const Color(0xFF0095F6),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _isFollowing
                              ? const Color(0xFFDBDBDB)
                              : const Color(0xFF0095F6),
                        ),
                      ),
                      child: Text(
                        _isFollowing ? 'Following' : 'Follow',
                        style: TextStyle(
                          color: _isFollowing ? Colors.black : Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ProfileButton(label: 'Message', onTap: () {}),
                ),
                const SizedBox(width: 8),
                _ProfileButton(
                  label: '',
                  icon: Icons.person_add_outlined,
                  onTap: () {},
                  isSmall: true,
                ),
              ],
            ),
    );
  }

  Widget _buildHighlights(UserModel user) {
    if (user.highlights.isEmpty) return const SizedBox(height: 16);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        SizedBox(
          height: 98,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            scrollDirection: Axis.horizontal,
            itemCount: user.highlights.length + 1,
            itemBuilder: (ctx, i) {
              if (i == 0) {
                return _HighlightBubble(
                  label: 'New',
                  imageUrl: '',
                  isAdd: true,
                  onTap: () {},
                );
              }
              return _HighlightBubble(
                label: user.highlights[i - 1],
                imageUrl:
                    'https://picsum.photos/seed/${user.highlights[i - 1]}/100',
                onTap: () {},
              );
            },
          ),
        ),
        const SizedBox(height: 4),
      ],
    );
  }

  void _showFollowersList(BuildContext context, String title) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        expand: false,
        builder: (_, scrollController) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 16)),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: mockUsers.length,
                itemBuilder: (ctx, i) => ListTile(
                  leading: CircleAvatar(
                    backgroundImage:
                        NetworkImage(mockUsers[i].profilePic),
                  ),
                  title: Text(mockUsers[i].username,
                      style:
                          const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(mockUsers[i].fullName),
                  trailing: const Text('Follow',
                      style: TextStyle(
                          color: Color(0xFF0095F6),
                          fontWeight: FontWeight.w600)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 17,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 13),
        ),
      ],
    );
  }
}

class _ProfileButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool isSmall;

  const _ProfileButton({
    required this.label,
    required this.onTap,
    this.icon,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 34,
        padding: isSmall
            ? const EdgeInsets.symmetric(horizontal: 12)
            : const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFDBDBDB)),
        ),
        child: icon != null
            ? Icon(icon, size: 18)
            : Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
      ),
    );
  }
}

class _HighlightBubble extends StatelessWidget {
  final String label;
  final String imageUrl;
  final VoidCallback onTap;
  final bool isAdd;

  const _HighlightBubble({
    required this.label,
    required this.imageUrl,
    required this.onTap,
    this.isAdd = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFDBDBDB), width: 1),
                color: const Color(0xFFF5F5F5),
              ),
              child: isAdd
                  ? const Icon(Icons.add, size: 28)
                  : ClipOval(
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Container(color: const Color(0xFFEFEFEF)),
                      ),
                    ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 11),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _PostsGrid extends StatelessWidget {
  final List<PostModel> posts;

  const _PostsGrid({required this.posts});

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(CupertinoIcons.camera, size: 60, color: Color(0xFFDBDBDB)),
            SizedBox(height: 16),
            Text('No posts yet',
                style:
                    TextStyle(color: Color(0xFF737373), fontSize: 16)),
          ],
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(1),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
      ),
      itemCount: posts.length,
      itemBuilder: (ctx, i) => GestureDetector(
        onTap: () => Navigator.push(
          ctx,
          MaterialPageRoute(builder: (_) => PostDetailScreen(post: posts[i])),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              posts[i].images.first,
              fit: BoxFit.cover,
              loadingBuilder: (ctx, child, progress) {
                if (progress == null) return child;
                return Container(color: const Color(0xFFF0F0F0));
              },
            ),
            if (posts[i].images.length > 1)
              const Positioned(
                top: 6,
                right: 6,
                child: Icon(
                  CupertinoIcons.rectangle_stack_fill,
                  color: Colors.white,
                  size: 18,
                  shadows: [Shadow(color: Colors.black38, blurRadius: 4)],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  const _TabBarDelegate(this.tabBar);

  @override
  Widget build(
          BuildContext context, double shrinkOffset, bool overlapsContent) =>
      Container(color: Colors.white, child: tabBar);

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(_TabBarDelegate old) => false;
}
