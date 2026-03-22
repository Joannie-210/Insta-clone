import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../models/models.dart';

class _ChatMessage {
  final String text;
  final bool isMe;
  final String time;

  const _ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
  });
}

class ChatScreen extends StatefulWidget {
  final MessageModel message;

  const ChatScreen({super.key, required this.message});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  late List<_ChatMessage> _messages;

  @override
  void initState() {
    super.initState();
    _messages = [
      _ChatMessage(text: 'Hey! How are you?', isMe: false, time: '10:30 AM'),
      _ChatMessage(
          text: 'I\'m doing great, thanks! Just checked out your latest post.',
          isMe: true,
          time: '10:31 AM'),
      _ChatMessage(
          text: 'Oh really? What did you think?',
          isMe: false,
          time: '10:31 AM'),
      _ChatMessage(
          text: 'Absolutely loved it! The lighting in that shot was incredible 📸',
          isMe: true,
          time: '10:32 AM'),
      _ChatMessage(
          text: 'Haha thank you so much! Took me forever to get right',
          isMe: false,
          time: '10:33 AM'),
      _ChatMessage(
          text: widget.message.lastMessage,
          isMe: widget.message.lastMessage.startsWith('You:'),
          time: widget.message.time),
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text: text, isMe: true, time: 'Just now'));
      _controller.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.message.user;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.chevron_left),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage(user.profilePic),
                ),
                if (widget.message.isOnline)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: const Color(0xFF44BF00),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.username,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: Colors.black),
                ),
                Text(
                  widget.message.isOnline ? 'Active now' : 'Active 2h ago',
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF737373)),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.phone, size: 24),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(CupertinoIcons.video_camera, size: 26),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.info_outline, size: 24),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _messages.length,
              itemBuilder: (ctx, i) => _buildBubble(_messages[i]),
            ),
          ),
          const Divider(height: 1),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildBubble(_ChatMessage msg) {
    return Padding(
      padding: EdgeInsets.only(
        left: msg.isMe ? 60 : 0,
        right: msg.isMe ? 0 : 60,
        bottom: 4,
      ),
      child: Row(
        mainAxisAlignment:
            msg.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!msg.isMe) ...[
            CircleAvatar(
              radius: 14,
              backgroundImage:
                  NetworkImage(widget.message.user.profilePic),
            ),
            const SizedBox(width: 6),
          ],
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: msg.isMe
                  ? const Color(0xFF0095F6)
                  : const Color(0xFFEFEFEF),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(18),
                topRight: const Radius.circular(18),
                bottomLeft:
                    Radius.circular(msg.isMe ? 18 : 4),
                bottomRight:
                    Radius.circular(msg.isMe ? 4 : 18),
              ),
            ),
            child: Text(
              msg.text,
              style: TextStyle(
                color: msg.isMe ? Colors.white : Colors.black,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(CupertinoIcons.camera, size: 26),
              onPressed: () {},
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFDBDBDB)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Message...',
                          hintStyle: TextStyle(color: Color(0xFF737373)),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                        textInputAction: TextInputAction.send,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.mic_none, size: 22,
                              color: Color(0xFF737373)),
                          onPressed: () {},
                          constraints: const BoxConstraints(
                              minWidth: 36, minHeight: 36),
                        ),
                        IconButton(
                          icon: const Icon(Icons.image_outlined, size: 22,
                              color: Color(0xFF737373)),
                          onPressed: () {},
                          constraints: const BoxConstraints(
                              minWidth: 36, minHeight: 36),
                        ),
                        IconButton(
                          icon: const Icon(Icons.emoji_emotions_outlined,
                              size: 22, color: Color(0xFF737373)),
                          onPressed: () {},
                          constraints: const BoxConstraints(
                              minWidth: 36, minHeight: 36),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.send, color: Color(0xFF0095F6)),
              onPressed: _sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}
