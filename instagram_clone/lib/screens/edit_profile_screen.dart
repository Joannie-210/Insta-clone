import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../data/mock_data.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _usernameController;
  late TextEditingController _bioController;
  late TextEditingController _websiteController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: currentUser.fullName);
    _usernameController = TextEditingController(text: currentUser.username);
    _bioController = TextEditingController(text: currentUser.bio);
    _websiteController = TextEditingController(text: 'linktr.ee/yourname');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _bioController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.xmark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Edit profile',
            style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.check,
                color: Color(0xFF0095F6), size: 26),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile photo
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundImage:
                            NetworkImage(currentUser.profilePic),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(
                            color: Color(0xFF0095F6),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.camera_alt,
                              color: Colors.white, size: 16),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Edit picture or avatar',
                    style: TextStyle(
                        color: Color(0xFF0095F6),
                        fontWeight: FontWeight.w600,
                        fontSize: 14),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            // Fields
            _EditField(label: 'Name', controller: _nameController),
            const Divider(height: 1),
            _EditField(label: 'Username', controller: _usernameController),
            const Divider(height: 1),
            _EditField(
                label: 'Website', controller: _websiteController),
            const Divider(height: 1),
            _EditField(
              label: 'Bio',
              controller: _bioController,
              maxLines: 4,
            ),
            const Divider(height: 1),
            const SizedBox(height: 16),
            // Personal info section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Personal information',
                    style: TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Provide your personal information, even if the account is used for a business, a pet or something else. This won\'t be a part of your public profile.',
                    style: TextStyle(
                        color: Colors.grey[600], fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  _EditField(
                    label: 'Email',
                    controller: TextEditingController(
                        text: 'yourname@example.com'),
                  ),
                  const Divider(height: 1),
                  _EditField(
                    label: 'Phone',
                    controller: TextEditingController(
                        text: '+1 (555) 000-0000'),
                  ),
                  const Divider(height: 1),
                  _EditField(
                    label: 'Gender',
                    controller:
                        TextEditingController(text: 'Prefer not to say'),
                    isReadOnly: true,
                  ),
                  const Divider(height: 1),
                ],
              ),
            ),
            const SizedBox(height: 30),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Switch to Professional Account',
                style: TextStyle(
                    color: Color(0xFF0095F6),
                    fontWeight: FontWeight.w600,
                    fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final int maxLines;
  final bool isReadOnly;

  const _EditField({
    required this.label,
    required this.controller,
    this.maxLines = 1,
    this.isReadOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              readOnly: isReadOnly,
              maxLines: maxLines,
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
