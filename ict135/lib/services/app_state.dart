import 'package:flutter/material.dart';
import 'auth_service.dart';

class CommentItem {
  final String authorName;
  final String authorInitials;
  final Color authorColor;
  final String text;
  final String time;

  const CommentItem({
    required this.authorName,
    required this.authorInitials,
    required this.authorColor,
    required this.text,
    required this.time,
  });
}

class PostItem {
  final String id;
  final String authorName;
  final String authorInitials;
  final Color authorColor;
  final String time;
  final String audience;
  final String caption;
  final String? feeling;
  final String? location;
  final String? taggedFriend;
  final Color? photoColor;
  final bool isOwnPost;
  int likesCount;
  bool isLiked;
  bool isSaved;
  int sharesCount;
  final List<CommentItem> comments;

  PostItem({
    required this.id,
    required this.authorName,
    required this.authorInitials,
    required this.authorColor,
    required this.time,
    this.audience = 'Public',
    required this.caption,
    this.feeling,
    this.location,
    this.taggedFriend,
    this.photoColor,
    this.isOwnPost = false,
    required this.likesCount,
    this.isLiked = false,
    this.isSaved = false,
    this.sharesCount = 0,
    List<CommentItem>? comments,
  }) : comments = comments ?? [];
}

class StoryItem {
  final String id;
  final String name;
  final String initials;
  final Color color;
  final String text;
  final String time;
  bool isViewed;

  StoryItem({
    required this.id,
    required this.name,
    required this.initials,
    required this.color,
    required this.text,
    required this.time,
    this.isViewed = false,
  });
}

class FriendPerson {
  final String id;
  final String name;
  final String initials;
  final Color color;
  final int mutualFriends;
  final String bio;
  final String city;
  final String workplace;
  bool requestSent;

  FriendPerson({
    required this.id,
    required this.name,
    required this.initials,
    required this.color,
    required this.mutualFriends,
    this.bio = 'Facebook user',
    this.city = 'San Francisco, CA',
    this.workplace = 'Tech Community',
    this.requestSent = false,
  });
}

class VideoItem {
  final String id;
  final String pageName;
  final String initials;
  final Color color;
  final String time;
  final String title;
  final String duration;
  final String category;
  final String viewsLabel;
  int likesCount;
  bool isLiked;
  bool isSaved;
  bool isFollowing;
  int sharesCount;
  final List<CommentItem> comments;

  VideoItem({
    required this.id,
    required this.pageName,
    required this.initials,
    required this.color,
    required this.time,
    required this.title,
    required this.duration,
    required this.category,
    required this.viewsLabel,
    required this.likesCount,
    this.isLiked = false,
    this.isSaved = false,
    this.isFollowing = false,
    this.sharesCount = 12,
    List<CommentItem>? comments,
  }) : comments = comments ?? [];
}

class NotificationItem {
  final String id;
  final String name;
  final String initials;
  final Color color;
  final String text;
  final String time;
  final IconData badgeIcon;
  final Color badgeColor;
  final bool isNewSection;
  bool isUnread;

  NotificationItem({
    required this.id,
    required this.name,
    required this.initials,
    required this.color,
    required this.text,
    required this.time,
    required this.badgeIcon,
    required this.badgeColor,
    required this.isNewSection,
    required this.isUnread,
  });
}

class ChatMessage {
  final String text;
  final bool isMe;
  final String time;

  const ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
  });
}

class ChatThread {
  final String id;
  final String name;
  final String initials;
  final Color color;
  final bool isOnline;
  bool isUnread;
  final List<ChatMessage> messages;

  ChatThread({
    required this.id,
    required this.name,
    required this.initials,
    required this.color,
    this.isOnline = false,
    this.isUnread = false,
    required this.messages,
  });

  String get lastMessagePreview {
    if (messages.isEmpty) return 'Say hello!';
    final last = messages.last;
    return last.isMe ? 'You: ${last.text}' : last.text;
  }

  String get lastTime => messages.isEmpty ? 'Now' : messages.last.time;
}

class AppState extends ChangeNotifier {
  AppState._() {
    _seedInitialData();
  }

  static final AppState instance = AppState._();

  // Editable profile details for the current user
  String bio = 'Flutter Developer · Coffee & Hiking';
  String city = 'San Francisco, CA';
  String workplace = 'PixelCraft';
  Color coverColor = Colors.blue.shade200;

  // Settings toggles
  bool pushNotificationsEnabled = true;
  bool activeStatusEnabled = true;
  bool privateAccountEnabled = false;

  late List<PostItem> posts;
  late List<StoryItem> stories;
  late List<FriendPerson> friendRequests;
  late List<FriendPerson> friendSuggestions;
  late List<FriendPerson> friends;
  late List<VideoItem> videos;
  late List<NotificationItem> notifications;
  late List<ChatThread> chats;
  late List<String> recentSearches;

  int _idCounter = 100;
  String _nextId() => 'item_${_idCounter++}';

  String get currentUserName {
    final user = AuthService.currentUser;
    if (user == null) return 'Alex Rivera';
    final full = '${user.firstName} ${user.lastName}'.trim();
    return full.isEmpty ? 'Alex Rivera' : full;
  }

  String get currentUserInitials {
    final user = AuthService.currentUser;
    if (user == null) return 'AR';
    final first = user.firstName.isNotEmpty ? user.firstName[0] : '';
    final last = user.lastName.isNotEmpty ? user.lastName[0] : '';
    final initials = '$first$last'.toUpperCase();
    return initials.isEmpty ? 'AR' : initials;
  }

  int get unreadNotificationsCount =>
      notifications.where((n) => n.isUnread).length;

  int get unreadChatsCount => chats.where((c) => c.isUnread).length;

  List<PostItem> get ownPosts => posts.where((p) => p.isOwnPost).toList();

  List<PostItem> get savedPosts => posts.where((p) => p.isSaved).toList();

  List<VideoItem> get savedVideos => videos.where((v) => v.isSaved).toList();

  void reset() {
    bio = 'Flutter Developer · Coffee & Hiking';
    city = 'San Francisco, CA';
    workplace = 'PixelCraft';
    coverColor = Colors.blue.shade200;
    pushNotificationsEnabled = true;
    activeStatusEnabled = true;
    privateAccountEnabled = false;
    _idCounter = 100;
    _seedInitialData();
    notifyListeners();
  }

  void _seedInitialData() {
    stories = [
      StoryItem(
        id: 'story_1',
        name: 'Maya Lin',
        initials: 'ML',
        color: Colors.indigo,
        text: 'Golden hour walk along the waterfront!',
        time: '15m ago',
      ),
      StoryItem(
        id: 'story_2',
        name: 'Daniel Brooks',
        initials: 'DB',
        color: Colors.teal,
        text: 'Coffee + Flutter widgets all afternoon.',
        time: '1h ago',
      ),
      StoryItem(
        id: 'story_3',
        name: 'Sophia Patel',
        initials: 'SP',
        color: Colors.pink,
        text: 'Weekend hike at the ridge trail!',
        time: '3h ago',
      ),
    ];

    posts = [
      PostItem(
        id: 'post_1',
        authorName: 'Maya Lin',
        authorInitials: 'ML',
        authorColor: Colors.indigo,
        time: '15m',
        caption: 'Sunny afternoon walk by the bay!',
        photoColor: Colors.lightBlue.shade100,
        likesCount: 24,
        sharesCount: 2,
        comments: [
          const CommentItem(
            authorName: 'Daniel Brooks',
            authorInitials: 'DB',
            authorColor: Colors.teal,
            text: 'Looks so relaxing!',
            time: '10m',
          ),
          const CommentItem(
            authorName: 'Sophia Patel',
            authorInitials: 'SP',
            authorColor: Colors.pink,
            text: 'Save me a spot next time!',
            time: '5m',
          ),
        ],
      ),
      PostItem(
        id: 'post_2',
        authorName: 'Daniel Brooks',
        authorInitials: 'DB',
        authorColor: Colors.teal,
        time: '2h',
        caption: 'Working on a new Flutter UI project today.',
        likesCount: 18,
        sharesCount: 1,
        comments: [
          const CommentItem(
            authorName: 'Maya Lin',
            authorInitials: 'ML',
            authorColor: Colors.indigo,
            text: 'Can’t wait to see how it turns out!',
            time: '1h',
          ),
        ],
      ),
      PostItem(
        id: 'post_3',
        authorName: 'Alex Rivera',
        authorInitials: 'AR',
        authorColor: const Color(0xFF1877F2),
        time: '3h',
        caption: 'Morning trail run done before 8 AM!',
        isOwnPost: true,
        likesCount: 32,
        sharesCount: 1,
        comments: [
          const CommentItem(
            authorName: 'Maya Lin',
            authorInitials: 'ML',
            authorColor: Colors.indigo,
            text: 'Way to start the day strong!',
            time: '2h',
          ),
        ],
      ),
      PostItem(
        id: 'post_4',
        authorName: 'Alex Rivera',
        authorInitials: 'AR',
        authorColor: const Color(0xFF1877F2),
        time: '2d',
        caption: 'New minimal desk setup for the semester.',
        isOwnPost: true,
        likesCount: 48,
        sharesCount: 3,
      ),
    ];

    friendRequests = [
      FriendPerson(
        id: 'req_1',
        name: 'Noah Bennett',
        initials: 'NB',
        color: Colors.cyan,
        mutualFriends: 12,
        bio: 'Product Designer · Photography',
        city: 'Seattle, WA',
        workplace: 'Northwind Studio',
      ),
      FriendPerson(
        id: 'req_2',
        name: 'Chloe Ramirez',
        initials: 'CR',
        color: Colors.deepOrange,
        mutualFriends: 7,
        bio: 'CS Student · Robotics & Music',
        city: 'Austin, TX',
        workplace: 'State University Lab',
      ),
    ];

    friendSuggestions = [
      FriendPerson(
        id: 'sug_1',
        name: 'Olivia Foster',
        initials: 'OF',
        color: Colors.purple,
        mutualFriends: 5,
        bio: 'UX Researcher · Bookworm',
        city: 'Portland, OR',
        workplace: 'BrightPath',
      ),
      FriendPerson(
        id: 'sug_2',
        name: 'Lucas Wright',
        initials: 'LW',
        color: Colors.blueGrey,
        mutualFriends: 3,
        bio: 'Mobile Dev · Basketball',
        city: 'Denver, CO',
        workplace: 'Peak Apps',
      ),
    ];

    friends = [
      FriendPerson(
        id: 'fr_1',
        name: 'Maya Lin',
        initials: 'ML',
        color: Colors.indigo,
        mutualFriends: 18,
        bio: 'Visual Designer · Bay Area Trails',
        city: 'San Francisco, CA',
        workplace: 'Studio Harbor',
      ),
      FriendPerson(
        id: 'fr_2',
        name: 'Daniel Brooks',
        initials: 'DB',
        color: Colors.teal,
        mutualFriends: 14,
        bio: 'Flutter Enthusiast · Espresso Lover',
        city: 'Oakland, CA',
        workplace: 'AppForge',
      ),
      FriendPerson(
        id: 'fr_3',
        name: 'Sophia Patel',
        initials: 'SP',
        color: Colors.pink,
        mutualFriends: 9,
        bio: 'Data Analyst · Weekend Baker',
        city: 'San Jose, CA',
        workplace: 'Insight Labs',
      ),
    ];

    videos = [
      VideoItem(
        id: 'vid_1',
        pageName: 'Design Daily',
        initials: 'DD',
        color: Colors.blue,
        time: '2h',
        title: 'Simple Flutter UI Tips for Beginners',
        duration: '08:24',
        category: 'For You',
        viewsLabel: '32K views',
        likesCount: 1200,
        isFollowing: true,
        comments: [
          const CommentItem(
            authorName: 'Daniel Brooks',
            authorInitials: 'DB',
            authorColor: Colors.teal,
            text: 'Super helpful layout breakdown!',
            time: '1h',
          ),
        ],
      ),
      VideoItem(
        id: 'vid_2',
        pageName: 'Street Food Live',
        initials: 'SF',
        color: Colors.red,
        time: 'Live',
        title: 'Making Fresh Ramen Noodles',
        duration: 'LIVE',
        category: 'Live',
        viewsLabel: '6K watching',
        likesCount: 2800,
        comments: [
          const CommentItem(
            authorName: 'Maya Lin',
            authorInitials: 'ML',
            authorColor: Colors.indigo,
            text: 'Making me hungry right now!',
            time: '3m',
          ),
        ],
      ),
      VideoItem(
        id: 'vid_3',
        pageName: 'Pixel Arena',
        initials: 'PA',
        color: Colors.deepPurple,
        time: '5h',
        title: 'Top 10 Indie Games to Try This Weekend',
        duration: '12:10',
        category: 'Gaming',
        viewsLabel: '45K views',
        likesCount: 940,
      ),
      VideoItem(
        id: 'vid_4',
        pageName: 'Quick Craft Reels',
        initials: 'QC',
        color: Colors.orange,
        time: '1h',
        title: '60-Second Desk Cable Management Hack',
        duration: '00:58',
        category: 'Reels',
        viewsLabel: '88K views',
        likesCount: 3400,
        isFollowing: true,
      ),
    ];

    notifications = [
      NotificationItem(
        id: 'notif_1',
        name: 'Maya Lin',
        initials: 'ML',
        color: Colors.indigo,
        text: 'commented on your photo.',
        time: '10m',
        badgeIcon: Icons.comment,
        badgeColor: const Color(0xFF31A24C),
        isNewSection: true,
        isUnread: true,
      ),
      NotificationItem(
        id: 'notif_2',
        name: 'Daniel Brooks',
        initials: 'DB',
        color: Colors.teal,
        text: 'liked your post.',
        time: '45m',
        badgeIcon: Icons.thumb_up,
        badgeColor: const Color(0xFF1877F2),
        isNewSection: true,
        isUnread: true,
      ),
      NotificationItem(
        id: 'notif_3',
        name: 'Sophia Patel',
        initials: 'SP',
        color: Colors.pink,
        text: 'sent you a friend request.',
        time: '1d',
        badgeIcon: Icons.person_add,
        badgeColor: const Color(0xFF1877F2),
        isNewSection: false,
        isUnread: false,
      ),
    ];

    chats = [
      ChatThread(
        id: 'chat_1',
        name: 'Maya Lin',
        initials: 'ML',
        color: Colors.indigo,
        isOnline: true,
        isUnread: true,
        messages: [
          const ChatMessage(
            text: 'Hey! Are you free after class today?',
            isMe: false,
            time: '10m',
          ),
          const ChatMessage(
            text: 'Yes! Let’s grab iced coffee around 4.',
            isMe: true,
            time: '6m',
          ),
          const ChatMessage(
            text: 'See you at coffee later!',
            isMe: false,
            time: '2m',
          ),
        ],
      ),
      ChatThread(
        id: 'chat_2',
        name: 'Daniel Brooks',
        initials: 'DB',
        color: Colors.teal,
        isOnline: true,
        isUnread: false,
        messages: [
          const ChatMessage(
            text: 'Just finished the new screen layout.',
            isMe: false,
            time: '2h',
          ),
          const ChatMessage(
            text: 'Nice photo!',
            isMe: true,
            time: '1h',
          ),
        ],
      ),
      ChatThread(
        id: 'chat_3',
        name: 'Sophia Patel',
        initials: 'SP',
        color: Colors.pink,
        isOnline: false,
        isUnread: false,
        messages: [
          const ChatMessage(
            text: 'Thanks for sending the notes!',
            isMe: false,
            time: '1d',
          ),
        ],
      ),
    ];

    recentSearches = [
      'Maya Lin',
      'Flutter Developers',
      'Daniel Brooks',
    ];
  }

  // --- Post actions ---
  void addPost({
    required String caption,
    String audience = 'Public',
    String? feeling,
    String? location,
    String? taggedFriend,
    Color? photoColor,
  }) {
    posts.insert(
      0,
      PostItem(
        id: _nextId(),
        authorName: currentUserName,
        authorInitials: currentUserInitials,
        authorColor: const Color(0xFF1877F2),
        time: 'Just now',
        audience: audience,
        caption: caption.trim(),
        feeling: feeling,
        location: location,
        taggedFriend: taggedFriend,
        photoColor: photoColor,
        isOwnPost: true,
        likesCount: 0,
      ),
    );
    notifyListeners();
  }

  void deletePost(String postId) {
    posts.removeWhere((p) => p.id == postId);
    notifyListeners();
  }

  void togglePostLike(String postId) {
    final post = posts.firstWhere((p) => p.id == postId);
    post.isLiked = !post.isLiked;
    post.likesCount += post.isLiked ? 1 : -1;
    notifyListeners();
  }

  void addPostComment(String postId, String text) {
    final clean = text.trim();
    if (clean.isEmpty) return;
    final post = posts.firstWhere((p) => p.id == postId);
    post.comments.add(
      CommentItem(
        authorName: currentUserName,
        authorInitials: currentUserInitials,
        authorColor: const Color(0xFF1877F2),
        text: clean,
        time: 'Just now',
      ),
    );
    notifyListeners();
  }

  void sharePost(String postId) {
    final post = posts.firstWhere((p) => p.id == postId);
    post.sharesCount += 1;
    notifyListeners();
  }

  void toggleSavePost(String postId) {
    final post = posts.firstWhere((p) => p.id == postId);
    post.isSaved = !post.isSaved;
    notifyListeners();
  }

  // --- Story actions ---
  void addStory({required String text, required Color color}) {
    final clean = text.trim();
    if (clean.isEmpty) return;
    stories.insert(
      0,
      StoryItem(
        id: _nextId(),
        name: currentUserName,
        initials: currentUserInitials,
        color: color,
        text: clean,
        time: 'Just now',
      ),
    );
    notifyListeners();
  }

  void markStoryViewed(String storyId) {
    final idx = stories.indexWhere((s) => s.id == storyId);
    if (idx != -1 && !stories[idx].isViewed) {
      stories[idx].isViewed = true;
      notifyListeners();
    }
  }

  // --- Friend actions ---
  void confirmFriendRequest(String personId) {
    final idx = friendRequests.indexWhere((p) => p.id == personId);
    if (idx == -1) return;
    final person = friendRequests.removeAt(idx);
    friends.insert(0, person);
    notifications.insert(
      0,
      NotificationItem(
        id: _nextId(),
        name: person.name,
        initials: person.initials,
        color: person.color,
        text: 'is now your friend.',
        time: 'Just now',
        badgeIcon: Icons.people,
        badgeColor: const Color(0xFF1877F2),
        isNewSection: true,
        isUnread: true,
      ),
    );
    notifyListeners();
  }

  void deleteFriendRequest(String personId) {
    friendRequests.removeWhere((p) => p.id == personId);
    notifyListeners();
  }

  void toggleAddFriendSuggestion(String personId) {
    final idx = friendSuggestions.indexWhere((p) => p.id == personId);
    if (idx == -1) return;
    friendSuggestions[idx].requestSent = !friendSuggestions[idx].requestSent;
    notifyListeners();
  }

  void removeFriendSuggestion(String personId) {
    friendSuggestions.removeWhere((p) => p.id == personId);
    notifyListeners();
  }

  void unfriend(String personId) {
    friends.removeWhere((p) => p.id == personId);
    notifyListeners();
  }

  // --- Video actions ---
  void toggleVideoLike(String videoId) {
    final video = videos.firstWhere((v) => v.id == videoId);
    video.isLiked = !video.isLiked;
    video.likesCount += video.isLiked ? 1 : -1;
    notifyListeners();
  }

  void addVideoComment(String videoId, String text) {
    final clean = text.trim();
    if (clean.isEmpty) return;
    final video = videos.firstWhere((v) => v.id == videoId);
    video.comments.add(
      CommentItem(
        authorName: currentUserName,
        authorInitials: currentUserInitials,
        authorColor: const Color(0xFF1877F2),
        text: clean,
        time: 'Just now',
      ),
    );
    notifyListeners();
  }

  void shareVideo(String videoId) {
    final video = videos.firstWhere((v) => v.id == videoId);
    video.sharesCount += 1;
    notifyListeners();
  }

  void toggleSaveVideo(String videoId) {
    final video = videos.firstWhere((v) => v.id == videoId);
    video.isSaved = !video.isSaved;
    notifyListeners();
  }

  void toggleFollowPage(String videoId) {
    final video = videos.firstWhere((v) => v.id == videoId);
    video.isFollowing = !video.isFollowing;
    notifyListeners();
  }

  // --- Notification actions ---
  void markNotificationRead(String notifId) {
    final idx = notifications.indexWhere((n) => n.id == notifId);
    if (idx != -1 && notifications[idx].isUnread) {
      notifications[idx].isUnread = false;
      notifyListeners();
    }
  }

  void toggleNotificationRead(String notifId) {
    final idx = notifications.indexWhere((n) => n.id == notifId);
    if (idx != -1) {
      notifications[idx].isUnread = !notifications[idx].isUnread;
      notifyListeners();
    }
  }

  void markAllNotificationsRead() {
    for (final n in notifications) {
      n.isUnread = false;
    }
    notifyListeners();
  }

  void removeNotification(String notifId) {
    notifications.removeWhere((n) => n.id == notifId);
    notifyListeners();
  }

  // --- Messenger actions ---
  ChatThread getOrCreateChatWith(FriendPerson person) {
    final existingIdx = chats.indexWhere(
      (c) => c.name.toLowerCase() == person.name.toLowerCase(),
    );
    if (existingIdx != -1) {
      return chats[existingIdx];
    }
    final thread = ChatThread(
      id: _nextId(),
      name: person.name,
      initials: person.initials,
      color: person.color,
      isOnline: true,
      isUnread: false,
      messages: [],
    );
    chats.insert(0, thread);
    notifyListeners();
    return thread;
  }

  void markChatRead(String chatId) {
    final idx = chats.indexWhere((c) => c.id == chatId);
    if (idx != -1 && chats[idx].isUnread) {
      chats[idx].isUnread = false;
      notifyListeners();
    }
  }

  void sendChatMessage(String chatId, String text) {
    final clean = text.trim();
    if (clean.isEmpty) return;
    final idx = chats.indexWhere((c) => c.id == chatId);
    if (idx == -1) return;
    final thread = chats.removeAt(idx);
    thread.messages.add(ChatMessage(text: clean, isMe: true, time: 'Just now'));
    thread.isUnread = false;
    chats.insert(0, thread);
    notifyListeners();
  }

  // --- Search actions ---
  void addRecentSearch(String query) {
    final clean = query.trim();
    if (clean.isEmpty) return;
    recentSearches.removeWhere((s) => s.toLowerCase() == clean.toLowerCase());
    recentSearches.insert(0, clean);
    notifyListeners();
  }

  void removeRecentSearch(String query) {
    recentSearches.remove(query);
    notifyListeners();
  }

  // --- Profile & Settings actions ---
  void updateProfile({
    required String newBio,
    required String newCity,
    required String newWorkplace,
    required Color newCoverColor,
  }) {
    bio = newBio.trim().isEmpty ? bio : newBio.trim();
    city = newCity.trim().isEmpty ? city : newCity.trim();
    workplace = newWorkplace.trim().isEmpty ? workplace : newWorkplace.trim();
    coverColor = newCoverColor;
    notifyListeners();
  }

  void updateCoverColor(Color color) {
    coverColor = color;
    notifyListeners();
  }

  void updateSettings({
    bool? pushNotifications,
    bool? activeStatus,
    bool? privateAccount,
  }) {
    if (pushNotifications != null) pushNotificationsEnabled = pushNotifications;
    if (activeStatus != null) activeStatusEnabled = activeStatus;
    if (privateAccount != null) privateAccountEnabled = privateAccount;
    notifyListeners();
  }
}
