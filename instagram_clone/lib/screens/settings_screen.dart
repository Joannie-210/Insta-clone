import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
        title: const Text('Settings and activity',
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFEFEFEF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search',
                  hintStyle: TextStyle(color: Color(0xFF737373)),
                  prefixIcon: Icon(CupertinoIcons.search,
                      color: Color(0xFF737373), size: 18),
                  contentPadding: EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
          ),
          // Meta Accounts Center
          _SettingsCard(
            children: [
              _SettingsTile(
                icon: Icons.people_outline,
                title: 'Accounts Center',
                subtitle: 'Manage connected accounts, sharing and more.',
                hasArrow: true,
                onTap: () {},
              ),
            ],
          ),
          _SettingsSection(
            title: 'How you use Instagram',
            items: [
              _SettingsItem('Saved', CupertinoIcons.bookmark, () {}),
              _SettingsItem('Archive', CupertinoIcons.archivebox, () {}),
              _SettingsItem('Activity status', CupertinoIcons.chart_bar, () {}),
              _SettingsItem('Notifications', CupertinoIcons.bell, () {}),
              _SettingsItem('Time management', CupertinoIcons.timer, () {}),
            ],
          ),
          _SettingsSection(
            title: 'Who can see your content',
            items: [
              _SettingsItem('Account privacy', CupertinoIcons.lock, () {}),
              _SettingsItem('Close friends', CupertinoIcons.star, () {}),
              _SettingsItem('Blocked', CupertinoIcons.xmark_circle, () {}),
              _SettingsItem(
                  'Hide story and live', CupertinoIcons.eye_slash, () {}),
            ],
          ),
          _SettingsSection(
            title: 'How others can interact with you',
            items: [
              _SettingsItem('Messages & story replies',
                  CupertinoIcons.chat_bubble_2, () {}),
              _SettingsItem('Tags & mentions',
                  CupertinoIcons.at, () {}),
              _SettingsItem('Comments', CupertinoIcons.chat_bubble, () {}),
              _SettingsItem('Sharing and remixes',
                  CupertinoIcons.arrowshape_turn_up_right, () {}),
              _SettingsItem(
                  'Restricted accounts', CupertinoIcons.minus_circle, () {}),
              _SettingsItem(
                  'Limited interactions', CupertinoIcons.hand_raised, () {}),
            ],
          ),
          _SettingsSection(
            title: 'Your app and media',
            items: [
              _SettingsItem('Archiving and downloading',
                  CupertinoIcons.arrow_down_circle, () {}),
              _SettingsItem(
                  'QR code', CupertinoIcons.qrcode, () {}),
              _SettingsItem('Language',
                  CupertinoIcons.globe, () {}),
              _SettingsItem('Accessibility',
                  CupertinoIcons.person_circle, () {}),
              _SettingsItem('Captions', CupertinoIcons.text_quote, () {}),
              _SettingsItem(
                  'Data usage & media quality', CupertinoIcons.gauge, () {}),
            ],
          ),
          _SettingsSection(
            title: 'For professionals',
            items: [
              _SettingsItem(
                  'Account type and tools', Icons.bar_chart, () {}),
              _SettingsItem('Creator content',
                  CupertinoIcons.pencil_circle, () {}),
              _SettingsItem('Brand partnerships',
                  CupertinoIcons.link, () {}),
            ],
          ),
          _SettingsSection(
            title: 'More info and support',
            items: [
              _SettingsItem('Help', CupertinoIcons.question_circle, () {}),
              _SettingsItem(
                  'Privacy center', CupertinoIcons.shield, () {}),
              _SettingsItem(
                  'Account Status', CupertinoIcons.checkmark_shield, () {}),
              _SettingsItem('About', CupertinoIcons.info_circle, () {}),
            ],
          ),
          // Log out
          Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () => _showLogout(context),
              child: const Text(
                'Log out',
                style: TextStyle(
                    color: Color(0xFF0095F6),
                    fontSize: 14,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  void _showLogout(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('Log Out'),
        content:
            const Text('Are you sure you want to log out?'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Log Out'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

class _SettingsItem {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  _SettingsItem(this.title, this.icon, this.onTap);
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<_SettingsItem> items;

  const _SettingsSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
          child: Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: Color(0xFF737373)),
          ),
        ),
        _SettingsCard(
          children: items
              .map((item) => _SettingsTile(
                    icon: item.icon,
                    title: item.title,
                    onTap: item.onTap,
                    hasArrow: true,
                  ))
              .toList(),
        ),
      ],
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Color(0xFFEFEFEF)),
          bottom: BorderSide(color: Color(0xFFEFEFEF)),
        ),
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool hasArrow;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.hasArrow = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Icon(icon, size: 22, color: Colors.black87),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontSize: 14)),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF737373)),
                    ),
                ],
              ),
            ),
            if (hasArrow)
              const Icon(CupertinoIcons.chevron_right,
                  size: 16, color: Color(0xFF737373)),
          ],
        ),
      ),
    );
  }
}
