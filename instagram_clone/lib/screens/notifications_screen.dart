import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import 'profile_screen.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = mockNotifications;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Notifications',
            style: TextStyle(fontWeight: FontWeight.w700)),
        elevation: 0,
      ),
      body: ListView(
        children: [
          _NotifSection(
            title: 'New',
            notifications: notifications.take(3).toList(),
          ),
          _NotifSection(
            title: 'This week',
            notifications: notifications.skip(3).take(3).toList(),
          ),
          _NotifSection(
            title: 'This month',
            notifications: notifications.skip(6).toList(),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _NotifSection extends StatelessWidget {
  final String title;
  final List<NotificationModel> notifications;

  const _NotifSection({required this.title, required this.notifications});

  @override
  Widget build(BuildContext context) {
    if (notifications.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ),
        ...notifications.map((n) => _NotifTile(notification: n)),
      ],
    );
  }
}

class _NotifTile extends StatefulWidget {
  final NotificationModel notification;
  const _NotifTile({required this.notification});

  @override
  State<_NotifTile> createState() => _NotifTileState();
}

class _NotifTileState extends State<_NotifTile> {
  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    final n = widget.notification;
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProfileScreen(user: n.user)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage(n.user.profilePic),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 13.5),
                  children: [
                    TextSpan(
                      text: n.user.username,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const TextSpan(text: ' '),
                    TextSpan(text: n.action),
                    const TextSpan(text: ' '),
                    TextSpan(
                      text: n.timeAgo,
                      style: const TextStyle(color: Color(0xFF737373)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            if (n.type == NotificationType.follow)
              GestureDetector(
                onTap: () => setState(() => _isFollowing = !_isFollowing),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                      fontSize: 13,
                    ),
                  ),
                ),
              )
            else if (n.postImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.network(
                  n.postImage!,
                  width: 44,
                  height: 44,
                  fit: BoxFit.cover,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
