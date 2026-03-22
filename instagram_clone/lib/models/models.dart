class UserModel {
  final String id;
  final String username;
  final String fullName;
  final String bio;
  final String profilePic;
  final int posts;
  final int followers;
  final int following;
  final bool isVerified;
  final bool isFollowing;
  final List<String> highlights;

  const UserModel({
    required this.id,
    required this.username,
    required this.fullName,
    required this.bio,
    required this.profilePic,
    required this.posts,
    required this.followers,
    required this.following,
    this.isVerified = false,
    this.isFollowing = false,
    this.highlights = const [],
  });
}

class StoryModel {
  final String id;
  final UserModel user;
  final List<String> images;
  bool isSeen;

  StoryModel({
    required this.id,
    required this.user,
    required this.images,
    this.isSeen = false,
  });
}

class PostModel {
  final String id;
  final UserModel user;
  final List<String> images;
  final String caption;
  int likes;
  final int comments;
  final String timeAgo;
  bool isLiked;
  bool isBookmarked;
  final String location;

  PostModel({
    required this.id,
    required this.user,
    required this.images,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.timeAgo,
    this.isLiked = false,
    this.isBookmarked = false,
    this.location = '',
  });
}

class CommentModel {
  final String id;
  final UserModel user;
  final String text;
  final String timeAgo;
  final int likes;

  const CommentModel({
    required this.id,
    required this.user,
    required this.text,
    required this.timeAgo,
    this.likes = 0,
  });
}

class MessageModel {
  final String id;
  final UserModel user;
  final String lastMessage;
  final String time;
  final bool isRead;
  final int unreadCount;
  final bool isOnline;

  const MessageModel({
    required this.id,
    required this.user,
    required this.lastMessage,
    required this.time,
    this.isRead = true,
    this.unreadCount = 0,
    this.isOnline = false,
  });
}

class ReelModel {
  final String id;
  final UserModel user;
  final String thumbnail;
  final String caption;
  int likes;        // ✅ removed final — now mutable
  final int comments;
  bool isLiked;

  ReelModel({
    required this.id,
    required this.user,
    required this.thumbnail,
    required this.caption,
    required this.likes,
    required this.comments,
    this.isLiked = false,
  });
}

class NotificationModel {
  final String id;
  final UserModel user;
  final String action;
  final String? postImage;
  final String timeAgo;
  final NotificationType type;

  const NotificationModel({
    required this.id,
    required this.user,
    required this.action,
    this.postImage,
    required this.timeAgo,
    required this.type,
  });
}

enum NotificationType { like, comment, follow, mention, tag }