import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import 'profile_screen.dart';
import 'post_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _controller = TextEditingController();
  bool _searching = false;
  String _query = '';

  final List<String> _tabs = ['Top', 'Accounts', 'Audio', 'Tags', 'Places'];
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchBar(),
            if (_searching) _buildSearchResults() else _buildExploreGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFEFEFEF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                controller: _controller,
                onTap: () => setState(() => _searching = true),
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search',
                  hintStyle: const TextStyle(color: Color(0xFF737373)),
                  prefixIcon: const Icon(CupertinoIcons.search,
                      color: Color(0xFF737373), size: 18),
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
          ),
          if (_searching) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                setState(() {
                  _searching = false;
                  _query = '';
                  _controller.clear();
                });
                FocusScope.of(context).unfocus();
              },
              child: const Text(
                'Cancel',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return Expanded(
      child: Column(
        children: [
          // Tabs
          SizedBox(
            height: 36,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _tabs.length,
              itemBuilder: (_, i) => GestureDetector(
                onTap: () => setState(() => _tabIndex = i),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: _tabIndex == i ? Colors.black : const Color(0xFFEFEFEF),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    _tabs[i],
                    style: TextStyle(
                      color: _tabIndex == i ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: mockUsers.length,
              itemBuilder: (ctx, i) {
                final user = mockUsers[i];
                return ListTile(
                  leading: CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(user.profilePic),
                  ),
                  title: Row(
                    children: [
                      Text(user.username,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      if (user.isVerified) ...[
                        const SizedBox(width: 4),
                        const Icon(Icons.verified,
                            color: Color(0xFF0095F6), size: 13),
                      ],
                    ],
                  ),
                  subtitle: Text(user.fullName,
                      style: const TextStyle(color: Color(0xFF737373))),
                  trailing: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      minimumSize: const Size(0, 30),
                      side: const BorderSide(color: Color(0xFFDBDBDB)),
                    ),
                    child: Text(
                      user.isFollowing ? 'Following' : 'Follow',
                      style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 13),
                    ),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => ProfileScreen(user: user)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExploreGrid() {
    final posts = mockPosts;
    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.all(1),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 2,
          crossAxisSpacing: 2,
        ),
        itemCount: posts.length * 2 + exploreImages.length,
        itemBuilder: (ctx, i) {
          // Make first item in each row span 2 columns (featured)
          final imageIndex = i % exploreImages.length;
          final imageUrl = exploreImages[imageIndex];
          return GestureDetector(
            onTap: () => Navigator.push(
              ctx,
              MaterialPageRoute(
                builder: (_) => PostDetailScreen(
                  post: posts[i % posts.length],
                ),
              ),
            ),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (ctx, child, progress) {
                if (progress == null) return child;
                return Container(color: const Color(0xFFF0F0F0));
              },
            ),
          );
        },
      ),
    );
  }
}
