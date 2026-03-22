import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedGalleryIndex = -1;

  final List<String> _tabs = ['POST', 'STORY', 'REEL', 'LIVE'];
  final List<String> _galleryImages = [
    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=300',
    'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=300',
    'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=300',
    'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=300',
    'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=300',
    'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300',
    'https://images.unsplash.com/photo-1493246507139-91e8fad9978e?w=300',
    'https://images.unsplash.com/photo-1547891654-e66ed7ebb968?w=300',
    'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=300',
    'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=300',
    'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=300',
    'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=300',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _selectedGalleryIndex = 0;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(CupertinoIcons.xmark,
                        color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    'New post',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _selectedGalleryIndex >= 0
                        ? () => _navigateToCaption(context)
                        : null,
                    child: const Text(
                      'Next',
                      style: TextStyle(
                          color: Color(0xFF0095F6),
                          fontWeight: FontWeight.w700,
                          fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            // Preview
            AspectRatio(
              aspectRatio: 1,
              child: _selectedGalleryIndex >= 0
                  ? Image.network(
                      _galleryImages[_selectedGalleryIndex],
                      fit: BoxFit.cover,
                    )
                  : Container(color: Colors.grey[900]),
            ),
            // Tab bar
            Container(
              color: Colors.black,
              child: TabBar(
                controller: _tabController,
                tabs: _tabs
                    .map((t) => Tab(
                          child: Text(
                            t,
                            style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5),
                          ),
                        ))
                    .toList(),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.white,
                indicatorWeight: 2,
              ),
            ),
            // Gallery
            Expanded(
              child: Container(
                color: Colors.black,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Row(
                        children: [
                          Row(
                            children: [
                              const Text('Recents',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600)),
                              const SizedBox(width: 4),
                              const Icon(
                                  CupertinoIcons.chevron_down,
                                  color: Colors.white,
                                  size: 14),
                            ],
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.grey[800],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.photo_library_outlined,
                                    color: Colors.white, size: 16),
                                const SizedBox(width: 4),
                                const Text('SELECT MULTIPLE',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.grey[800],
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(CupertinoIcons.camera,
                                color: Colors.white, size: 16),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.all(1),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          mainAxisSpacing: 2,
                          crossAxisSpacing: 2,
                        ),
                        itemCount: _galleryImages.length,
                        itemBuilder: (ctx, i) => GestureDetector(
                          onTap: () =>
                              setState(() => _selectedGalleryIndex = i),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                _galleryImages[i],
                                fit: BoxFit.cover,
                              ),
                              if (_selectedGalleryIndex == i)
                                Container(
                                  color: Colors.blue.withOpacity(0.3),
                                  child: Align(
                                    alignment: Alignment.topRight,
                                    child: Container(
                                      margin: const EdgeInsets.all(4),
                                      width: 22,
                                      height: 22,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF0095F6),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.check,
                                          color: Colors.white, size: 14),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToCaption(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _CaptionScreen(
            imageUrl: _galleryImages[_selectedGalleryIndex]),
      ),
    );
  }
}

class _CaptionScreen extends StatefulWidget {
  final String imageUrl;
  const _CaptionScreen({required this.imageUrl});

  @override
  State<_CaptionScreen> createState() => _CaptionScreenState();
}

class _CaptionScreenState extends State<_CaptionScreen> {
  final _captionController = TextEditingController();
  final _locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.chevron_left),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('New post',
            style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: const Text(
              'Share',
              style: TextStyle(
                  color: Color(0xFF0095F6),
                  fontWeight: FontWeight.w700,
                  fontSize: 16),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.network(
                      widget.imageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _captionController,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Write a caption...',
                        hintStyle:
                            TextStyle(color: Color(0xFF737373)),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              title: const Text('Tag people'),
              trailing: const Icon(CupertinoIcons.chevron_right,
                  size: 16, color: Color(0xFF737373)),
              onTap: () {},
            ),
            const Divider(height: 1),
            ListTile(
              title: const Text('Add location'),
              trailing: const Icon(CupertinoIcons.chevron_right,
                  size: 16, color: Color(0xFF737373)),
              onTap: () {},
            ),
            const Divider(height: 1),
            ListTile(
              title: const Text('Add music'),
              trailing: const Icon(CupertinoIcons.chevron_right,
                  size: 16, color: Color(0xFF737373)),
              onTap: () {},
            ),
            const Divider(height: 1),
            ListTile(
              title: const Text('Also share to'),
              trailing: const Icon(CupertinoIcons.chevron_right,
                  size: 16, color: Color(0xFF737373)),
              onTap: () {},
            ),
            const Divider(height: 1),
            ListTile(
              title: const Text('Advanced settings'),
              trailing: const Icon(CupertinoIcons.chevron_right,
                  size: 16, color: Color(0xFF737373)),
              onTap: () {},
            ),
            const Divider(height: 1),
          ],
        ),
      ),
    );
  }
}
