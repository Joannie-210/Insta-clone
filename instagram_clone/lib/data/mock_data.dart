import '../models/models.dart';

// ─── Users ───────────────────────────────────────────────────────────────────

const UserModel currentUser = UserModel(
  id: 'u0',
  username: 'your_username',
  fullName: 'Your Name',
  bio: '📸 Living life one photo at a time\n✈️ Traveler | 🍕 Foodie | 💡 Creator\nPortfolio → linktr.ee/yourname',
  profilePic: 'https://i.pravatar.cc/150?img=33',
  posts: 42,
  followers: 1284,
  following: 387,
  isVerified: false,
  highlights: ['Travel', 'Food', 'Friends', 'Fitness', 'Art'],
);

final List<UserModel> mockUsers = [
  const UserModel(
    id: 'u1',
    username: 'natgeo',
    fullName: 'National Geographic',
    bio:
        'Experience the world through the eyes of National Geographic photographers.\nSharing stories that matter.',
    profilePic: 'https://i.pravatar.cc/150?img=1',
    posts: 3820,
    followers: 296000000,
    following: 170,
    isVerified: true,
  ),
  const UserModel(
    id: 'u2',
    username: 'sophie.wanderlust',
    fullName: 'Sophie Laurent',
    bio: '🌍 Travel photographer\n🇫🇷 Paris-based\n✨ Finding magic everywhere',
    profilePic: 'https://i.pravatar.cc/150?img=5',
    posts: 834,
    followers: 94200,
    following: 510,
    isVerified: false,
    isFollowing: true,
  ),
  const UserModel(
    id: 'u3',
    username: 'chef.marco',
    fullName: 'Marco Ricci',
    bio:
        '👨‍🍳 Michelin-starred chef\n🍝 Italian cuisine lover\n🔥 New cookbook out now!',
    profilePic: 'https://i.pravatar.cc/150?img=12',
    posts: 1203,
    followers: 512000,
    following: 320,
    isVerified: true,
    isFollowing: true,
  ),
  const UserModel(
    id: 'u4',
    username: 'lena.fitlife',
    fullName: 'Lena Müller',
    bio:
        '💪 Fitness coach & nutritionist\n🥗 Healthy recipes\n📩 DM for coaching',
    profilePic: 'https://i.pravatar.cc/150?img=9',
    posts: 677,
    followers: 213000,
    following: 890,
    isVerified: false,
    isFollowing: true,
  ),
  const UserModel(
    id: 'u5',
    username: 'jakephotography',
    fullName: 'Jake Morrison',
    bio: '📷 Street & portrait photographer\n🌆 NYC based\n🎞 Film > Digital',
    profilePic: 'https://i.pravatar.cc/150?img=15',
    posts: 445,
    followers: 78900,
    following: 430,
    isVerified: false,
  ),
  const UserModel(
    id: 'u6',
    username: 'aisha.designs',
    fullName: 'Aisha Okonkwo',
    bio:
        '🎨 UI/UX Designer & Illustrator\n✏️ Creating beautiful things\n🔗 Portfolio below',
    profilePic: 'https://i.pravatar.cc/150?img=44',
    posts: 289,
    followers: 45600,
    following: 600,
    isVerified: false,
    isFollowing: true,
  ),
  const UserModel(
    id: 'u7',
    username: 'travel.with.tom',
    fullName: 'Tom Bradley',
    bio:
        '✈️ 78 countries and counting\n🗺️ Adventure seeker\n📌 Currently: Bali, Indonesia',
    profilePic: 'https://i.pravatar.cc/150?img=53',
    posts: 1876,
    followers: 1200000,
    following: 712,
    isVerified: true,
    isFollowing: false,
  ),
  const UserModel(
    id: 'u8',
    username: 'luna.artsy',
    fullName: 'Luna Vasquez',
    bio: '🖌️ Contemporary artist\n🌙 Dreamscapes & abstracts\n🛒 Prints available',
    profilePic: 'https://i.pravatar.cc/150?img=47',
    posts: 312,
    followers: 34500,
    following: 410,
    isVerified: false,
  ),
];

// ─── Stories ─────────────────────────────────────────────────────────────────

List<StoryModel> get mockStories => [
      StoryModel(
        id: 's1',
        user: mockUsers[0],
        images: [
          'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=600',
        ],
        isSeen: false,
      ),
      StoryModel(
        id: 's2',
        user: mockUsers[1],
        images: [
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=600',
        ],
        isSeen: false,
      ),
      StoryModel(
        id: 's3',
        user: mockUsers[2],
        images: [
          'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=600',
        ],
        isSeen: true,
      ),
      StoryModel(
        id: 's4',
        user: mockUsers[3],
        images: [
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=600',
        ],
        isSeen: false,
      ),
      StoryModel(
        id: 's5',
        user: mockUsers[4],
        images: [
          'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=600',
        ],
        isSeen: true,
      ),
      StoryModel(
        id: 's6',
        user: mockUsers[5],
        images: [
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600',
        ],
        isSeen: false,
      ),
      StoryModel(
        id: 's7',
        user: mockUsers[6],
        images: [
          'https://images.unsplash.com/photo-1493246507139-91e8fad9978e?w=600',
        ],
        isSeen: false,
      ),
    ];

// ─── Posts ────────────────────────────────────────────────────────────────────

List<PostModel> get mockPosts => [
      PostModel(
        id: 'p1',
        user: mockUsers[0],
        images: [
          'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
        ],
        caption:
            'The mountains are calling and I must go. 🏔️ There\'s something humbling about standing at the peak and realizing how small we truly are. #NaturePhotography #Mountains #Travel #Adventure',
        likes: 48392,
        comments: 734,
        timeAgo: '2h',
        location: 'Swiss Alps, Switzerland',
        isLiked: false,
      ),
      PostModel(
        id: 'p2',
        user: mockUsers[1],
        images: [
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=800',
        ],
        caption:
            'Found this hidden gem while exploring Paris last weekend 🥐✨ The city of lights never disappoints. What\'s your favorite Paris spot? Drop it below! #Paris #FoodPhotography #Travel',
        likes: 12847,
        comments: 289,
        timeAgo: '4h',
        location: 'Paris, France',
        isLiked: true,
      ),
      PostModel(
        id: 'p3',
        user: mockUsers[2],
        images: [
          'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=800',
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=800',
          'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=800',
        ],
        caption:
            'Today\'s tasting menu 🍝 Three courses that took 12 hours to perfect. Food is art, food is love. New recipes on my blog now! #ChefLife #ItalianFood #MichelinStar',
        likes: 94321,
        comments: 1203,
        timeAgo: '6h',
        location: 'Rome, Italy',
        isLiked: false,
      ),
      PostModel(
        id: 'p4',
        user: mockUsers[3],
        images: [
          'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=800',
        ],
        caption:
            'Morning workout ✅ 5am club is worth it every single time 💪 Remember — every rep counts, every day matters. Save this for your next chest day! #FitLife #MorningWorkout #Fitness',
        likes: 31405,
        comments: 456,
        timeAgo: '8h',
        location: 'Berlin, Germany',
        isLiked: true,
      ),
      PostModel(
        id: 'p5',
        user: mockUsers[4],
        images: [
          'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=800',
        ],
        caption:
            'NYC at golden hour. No filter needed when the city paints itself like this. 🌆 #NYCPhotography #GoldenHour #StreetPhotography',
        likes: 8934,
        comments: 143,
        timeAgo: '10h',
        location: 'New York City, USA',
        isLiked: false,
      ),
      PostModel(
        id: 'p6',
        user: mockUsers[5],
        images: [
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
          'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=800',
        ],
        caption:
            'New brand identity project dropped! 🎨 Color theory is everything. Swipe to see the full system. #Design #BrandIdentity #UIDesign',
        likes: 5672,
        comments: 98,
        timeAgo: '1d',
        location: 'Lagos, Nigeria',
        isLiked: false,
      ),
      PostModel(
        id: 'p7',
        user: mockUsers[6],
        images: [
          'https://images.unsplash.com/photo-1493246507139-91e8fad9978e?w=800',
        ],
        caption:
            'Sunrise from 4,200m above sea level in Nepal. Woke up at 3am for this. Absolutely worth it. 🌅 #Nepal #Trekking #Himalayas #SunrisePhotography',
        likes: 287640,
        comments: 4231,
        timeAgo: '1d',
        location: 'Everest Base Camp, Nepal',
        isLiked: true,
      ),
      PostModel(
        id: 'p8',
        user: mockUsers[7],
        images: [
          'https://images.unsplash.com/photo-1547891654-e66ed7ebb968?w=800',
        ],
        caption:
            'New piece completed 🌙 "Lunar Dreams" — acrylic on canvas, 80x100cm. Available in my shop, link in bio! #Art #ContemporaryArt #Abstract',
        likes: 4290,
        comments: 87,
        timeAgo: '2d',
        isLiked: false,
      ),
    ];

// ─── Comments ─────────────────────────────────────────────────────────────────

List<CommentModel> mockComments = [
  CommentModel(
    id: 'c1',
    user: mockUsers[1],
    text: 'Absolutely breathtaking! 😍 Which camera are you using?',
    timeAgo: '1h',
    likes: 234,
  ),
  CommentModel(
    id: 'c2',
    user: mockUsers[2],
    text: 'This is incredible! The lighting is just perfect 🔥',
    timeAgo: '2h',
    likes: 87,
  ),
  CommentModel(
    id: 'c3',
    user: mockUsers[3],
    text: 'Goals! I need to visit this place ASAP 🙌',
    timeAgo: '3h',
    likes: 45,
  ),
  CommentModel(
    id: 'c4',
    user: mockUsers[4],
    text: 'The composition here is insane. Nature does it best.',
    timeAgo: '4h',
    likes: 29,
  ),
  CommentModel(
    id: 'c5',
    user: mockUsers[5],
    text: 'I was there last summer! Such an amazing place ❤️',
    timeAgo: '5h',
    likes: 18,
  ),
  CommentModel(
    id: 'c6',
    user: mockUsers[6],
    text: 'Shared this with my hiking group, everyone is obsessed!',
    timeAgo: '6h',
    likes: 12,
  ),
  CommentModel(
    id: 'c7',
    user: mockUsers[7],
    text: '🏔️🏔️🏔️ No words. Just beautiful.',
    timeAgo: '7h',
    likes: 9,
  ),
];

// ─── Messages ─────────────────────────────────────────────────────────────────

List<MessageModel> get mockMessages => [
      MessageModel(
        id: 'm1',
        user: mockUsers[1],
        lastMessage: 'That photo from yesterday was 🔥🔥',
        time: '2m',
        isRead: false,
        unreadCount: 3,
        isOnline: true,
      ),
      MessageModel(
        id: 'm2',
        user: mockUsers[2],
        lastMessage: 'Did you try that recipe I sent?',
        time: '45m',
        isRead: false,
        unreadCount: 1,
        isOnline: false,
      ),
      MessageModel(
        id: 'm3',
        user: mockUsers[3],
        lastMessage: 'You: Thanks for the tips! 💪',
        time: '2h',
        isRead: true,
        unreadCount: 0,
        isOnline: true,
      ),
      MessageModel(
        id: 'm4',
        user: mockUsers[4],
        lastMessage: 'Check out my new shot!',
        time: '5h',
        isRead: true,
        unreadCount: 0,
        isOnline: false,
      ),
      MessageModel(
        id: 'm5',
        user: mockUsers[5],
        lastMessage: 'You: Love the new design work!',
        time: '1d',
        isRead: true,
        unreadCount: 0,
        isOnline: false,
      ),
      MessageModel(
        id: 'm6',
        user: mockUsers[6],
        lastMessage: 'Bali next month?',
        time: '2d',
        isRead: true,
        unreadCount: 0,
        isOnline: true,
      ),
    ];

// ─── Reels ────────────────────────────────────────────────────────────────────

List<ReelModel> get mockReels => [
      ReelModel(
        id: 'r1',
        user: mockUsers[0],
        thumbnail:
            'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=600',
        caption: 'Mountain sunrise timelapse ⛰️ #NaturePhotography #Timelapse',
        likes: 284920,
        comments: 3421,
        isLiked: false,
      ),
      ReelModel(
        id: 'r2',
        user: mockUsers[1],
        thumbnail:
            'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=600',
        caption: 'Hidden Paris cafes you HAVE to visit 🥐☕ #Paris #Travel',
        likes: 93100,
        comments: 1203,
        isLiked: true,
      ),
      ReelModel(
        id: 'r3',
        user: mockUsers[2],
        thumbnail:
            'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=600',
        caption: 'How to make perfect pasta from scratch 🍝 #CookingTips',
        likes: 1200000,
        comments: 18932,
        isLiked: false,
      ),
      ReelModel(
        id: 'r4',
        user: mockUsers[3],
        thumbnail:
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=600',
        caption: '10-minute morning routine that will change your life 💪',
        likes: 472800,
        comments: 7834,
        isLiked: true,
      ),
      ReelModel(
        id: 'r5',
        user: mockUsers[4],
        thumbnail:
            'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=600',
        caption: 'NYC street photography BTS 📷 #StreetPhotography',
        likes: 38400,
        comments: 892,
        isLiked: false,
      ),
    ];

// ─── Notifications ────────────────────────────────────────────────────────────

List<NotificationModel> get mockNotifications => [
      NotificationModel(
        id: 'n1',
        user: mockUsers[1],
        action: 'liked your photo.',
        postImage:
            'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=100',
        timeAgo: '2m',
        type: NotificationType.like,
      ),
      NotificationModel(
        id: 'n2',
        user: mockUsers[2],
        action: 'started following you.',
        timeAgo: '15m',
        type: NotificationType.follow,
      ),
      NotificationModel(
        id: 'n3',
        user: mockUsers[3],
        action: 'commented: "This is incredible! 🔥"',
        postImage:
            'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=100',
        timeAgo: '1h',
        type: NotificationType.comment,
      ),
      NotificationModel(
        id: 'n4',
        user: mockUsers[4],
        action: 'liked your photo.',
        postImage:
            'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=100',
        timeAgo: '3h',
        type: NotificationType.like,
      ),
      NotificationModel(
        id: 'n5',
        user: mockUsers[5],
        action: 'mentioned you in a comment.',
        postImage:
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=100',
        timeAgo: '5h',
        type: NotificationType.mention,
      ),
      NotificationModel(
        id: 'n6',
        user: mockUsers[6],
        action: 'started following you.',
        timeAgo: '8h',
        type: NotificationType.follow,
      ),
      NotificationModel(
        id: 'n7',
        user: mockUsers[7],
        action: 'tagged you in a post.',
        postImage:
            'https://images.unsplash.com/photo-1547891654-e66ed7ebb968?w=100',
        timeAgo: '1d',
        type: NotificationType.tag,
      ),
      NotificationModel(
        id: 'n8',
        user: mockUsers[0],
        action: 'liked your photo.',
        postImage:
            'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=100',
        timeAgo: '2d',
        type: NotificationType.like,
      ),
    ];

// Explore grid images
final List<String> exploreImages = [
  'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
  'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=400',
  'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=400',
  'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400',
  'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=400',
  'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
  'https://images.unsplash.com/photo-1493246507139-91e8fad9978e?w=400',
  'https://images.unsplash.com/photo-1547891654-e66ed7ebb968?w=400',
  'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=400',
  'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=400',
  'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400',
  'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=400',
];
