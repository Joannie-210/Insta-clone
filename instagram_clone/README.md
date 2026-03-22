# 📸 Instagram Clone — Flutter

A full pixel-perfect simulation of Instagram built in Flutter, with mock/descriptive data populating every page. Every icon, button, and navigation element routes to its correct destination.

---

## ✅ Screens Implemented

| Screen | Description |
|---|---|
| **Home Feed** | Stories row, posts with double-tap like, carousel images, bookmark, share |
| **Explore / Search** | Grid layout, search bar with user results and tabs |
| **Reels** | Vertical scroll reel feed with like, comment, share, mute |
| **Notifications** | Grouped by time, follow/like/comment/mention/tag types |
| **Profile** | Stats, bio, highlights, post/reels/tags grid tabs |
| **Story Viewer** | Progress bar, tap to advance, reply, heart |
| **Post Detail** | Full post view with comments link |
| **Comments** | Full comment thread, add comment, like comments |
| **Messages (DMs)** | Active now, message requests banner, unread badges |
| **Chat** | Full chat UI with speech bubbles, send message |
| **Edit Profile** | Edit name, username, bio, website, photo |
| **Settings** | All settings sections with icons and arrows |
| **Camera / Create Post** | Gallery picker, tab bar (Post/Story/Reel/Live), caption screen |

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.0+
- Dart 3.0+
- Android Studio / VS Code with Flutter plugin
- An Android emulator or iOS Simulator (or physical device)

### Installation

```bash
# 1. Navigate to the project folder
cd instagram_clone

# 2. Get dependencies
flutter pub get

# 3. Run the app
flutter run
```

### Running on a specific device
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_id>
```

---

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point & theme
├── models/
│   └── models.dart              # All data models
├── data/
│   └── mock_data.dart           # Mock users, posts, stories, etc.
├── screens/
│   ├── main_screen.dart         # Bottom nav shell
│   ├── home_screen.dart         # Feed
│   ├── explore_screen.dart      # Explore / Search
│   ├── reels_screen.dart        # Reels
│   ├── notifications_screen.dart
│   ├── profile_screen.dart      # Own & other profiles
│   ├── story_view_screen.dart
│   ├── post_detail_screen.dart
│   ├── comments_screen.dart
│   ├── messages_screen.dart
│   ├── chat_screen.dart
│   ├── edit_profile_screen.dart
│   ├── settings_screen.dart
│   └── camera_screen.dart       # Create post
└── widgets/
    ├── post_card.dart           # Reusable post card
    └── story_bubble.dart        # Story ring bubble
```

---

## 🎨 Features

- **Like animation** — double-tap a post to trigger the heart pop animation
- **Story progress bars** — auto-advancing with tap-left / tap-right navigation
- **Image carousels** — swipe through multi-image posts with dot indicators
- **Reels feed** — vertical PageView scroll with like/comment/share sidebar
- **Real-time chat UI** — send messages and see them appear instantly
- **Follow toggle** — follow/unfollow with button state changes
- **Pull to refresh** — on the home feed
- **Sheet modals** — post options, share sheet, followers list
- **Tab bars** — profile grid tabs, explore search tabs
- **Instagram gradient rings** — on story bubbles and profile pictures

---

## 📦 Dependencies

```yaml
cached_network_image: ^3.3.1   # Network image caching
timeago: ^3.6.1                 # Human-readable time strings
cupertino_icons: ^1.0.6         # iOS-style icons
```

---

## 📸 Mock Data

All images are pulled from **Unsplash** and **Pravatar** (free placeholder APIs).
User data, posts, stories, reels, messages and notifications are all defined in `lib/data/mock_data.dart` — easy to edit or extend.

---

## 🔧 Customization

To add your own data, edit `lib/data/mock_data.dart`:
- `currentUser` — the logged-in user
- `mockUsers` — list of other users
- `mockPosts` — feed posts
- `mockStories` — story bubbles
- `mockReels` — reels content
- `mockMessages` — DM threads
- `mockNotifications` — activity notifications
