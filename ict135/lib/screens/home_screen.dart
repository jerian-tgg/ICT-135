import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/post_card.dart';
import 'create_post_screen.dart';
import 'friends_screen.dart';
import 'menu_screen.dart';
import 'messenger_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'watch_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    const pages = [
      _HomeFeedTab(),
      FriendsScreen(),
      WatchScreen(),
      NotificationsScreen(),
      MenuScreen(),
    ];

    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final unreadAlerts = AppState.instance.unreadNotificationsCount;
        return Scaffold(
          body: pages[_tabIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _tabIndex,
            onTap: (i) => setState(() => _tabIndex = i),
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.cardWhite,
            selectedItemColor: AppColors.primaryBlue,
            unselectedItemColor: AppColors.secondaryText,
            items: [
              const BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.people),
                label: 'Friends',
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.ondemand_video),
                label: 'Video',
              ),
              BottomNavigationBarItem(
                icon: Badge(
                  isLabelVisible: unreadAlerts > 0,
                  label: Text('$unreadAlerts'),
                  child: const Icon(Icons.notifications),
                ),
                label: 'Alerts',
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.menu),
                label: 'Menu',
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HomeFeedTab extends StatelessWidget {
  const _HomeFeedTab();

  FriendPerson? _findFriendByName(String name) {
    for (final f in AppState.instance.friends) {
      if (f.name == name) return f;
    }
    return null;
  }

  void _openStoryViewer(BuildContext context, StoryItem story) {
    AppState.instance.markStoryViewed(story.id);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: story.color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: SizedBox(
            height: 360,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: AppColors.cardWhite,
                        child: Text(
                          story.initials,
                          style: TextStyle(
                            color: story.color,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              story.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              story.time,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.pop(dialogContext),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Center(
                    child: Text(
                      story.text,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final appState = AppState.instance;
        final unreadChats = appState.unreadChatsCount;

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: const Text(
              'facebook',
              style: TextStyle(
                color: AppColors.primaryBlue,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              _circleButton(Icons.add, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CreatePostScreen()),
                );
              }),
              _circleButton(Icons.search, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const _SimpleSearchScreen(),
                  ),
                );
              }),
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Badge(
                  isLabelVisible: unreadChats > 0,
                  label: Text('$unreadChats'),
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColors.buttonGray,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        Icons.message,
                        size: 20,
                        color: AppColors.primaryText,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MessengerScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: ListView(
            children: [
              // Composer Box
              Container(
                color: AppColors.cardWhite,
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProfileScreen(),
                          ),
                        );
                      },
                      child: CircleAvatar(
                        backgroundColor: AppColors.primaryBlue,
                        child: Text(
                          appState.currentUserInitials,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CreatePostScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.divider),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const Text("What's on your mind?"),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Stories Row
              Container(
                color: AppColors.cardWhite,
                height: 170,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    _createStoryCard(context),
                    ...appState.stories.map(
                      (story) => Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: _storyCard(context, story),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Posts Feed
              ...appState.posts.map((post) {
                return PostCard(
                  post: post,
                  onAuthorTap: () {
                    final friend = post.isOwnPost
                        ? null
                        : _findFriendByName(post.authorName);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProfileScreen(person: friend),
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _createStoryCard(BuildContext context) {
    return GestureDetector(
      onTap: () => showCreateStoryDialog(context),
      child: Container(
        width: 105,
        decoration: BoxDecoration(
          color: AppColors.cardWhite,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.buttonGray,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(11)),
                ),
                child: const Icon(
                  Icons.person,
                  size: 38,
                  color: AppColors.secondaryText,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: AppColors.primaryBlue,
                    child: Icon(Icons.add, color: Colors.white, size: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Create Story',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _storyCard(BuildContext context, StoryItem story) {
    return GestureDetector(
      onTap: () => _openStoryViewer(context, story),
      child: Container(
        width: 105,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: story.color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: story.isViewed
                      ? Colors.white54
                      : AppColors.primaryBlue,
                  width: 2.5,
                ),
              ),
              child: CircleAvatar(
                radius: 15,
                backgroundColor: AppColors.cardWhite,
                child: Text(
                  story.initials,
                  style: TextStyle(
                    color: story.color,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Text(
              story.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: CircleAvatar(
        radius: 18,
        backgroundColor: AppColors.buttonGray,
        child: IconButton(
          padding: EdgeInsets.zero,
          icon: Icon(icon, size: 20, color: AppColors.primaryText),
          onPressed: onTap,
        ),
      ),
    );
  }
}

class _SimpleSearchScreen extends StatefulWidget {
  const _SimpleSearchScreen();

  @override
  State<_SimpleSearchScreen> createState() => _SimpleSearchScreenState();
}

class _SimpleSearchScreenState extends State<_SimpleSearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final appState = AppState.instance;
        final lower = _query.trim().toLowerCase();

        final matchingPeople = lower.isEmpty
            ? <FriendPerson>[]
            : [
                ...appState.friends,
                ...appState.friendRequests,
                ...appState.friendSuggestions,
              ].where((p) => p.name.toLowerCase().contains(lower)).toList();

        final matchingPosts = lower.isEmpty
            ? <PostItem>[]
            : appState.posts
                .where(
                  (p) =>
                      p.caption.toLowerCase().contains(lower) ||
                      p.authorName.toLowerCase().contains(lower),
                )
                .toList();

        return Scaffold(
          backgroundColor: AppColors.cardWhite,
          appBar: AppBar(
            title: TextField(
              controller: _controller,
              autofocus: true,
              onChanged: (value) => setState(() => _query = value),
              onSubmitted: (value) {
                appState.addRecentSearch(value);
              },
              decoration: InputDecoration(
                hintText: 'Search Facebook',
                border: InputBorder.none,
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
          ),
          body: lower.isEmpty
              ? ListView(
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 12, 16, 6),
                      child: Text(
                        'Recent',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (appState.recentSearches.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'No recent searches.',
                          style: TextStyle(color: AppColors.secondaryText),
                        ),
                      )
                    else
                      ...appState.recentSearches.map(
                        (text) => ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: AppColors.buttonGray,
                            child: Icon(
                              Icons.history,
                              color: AppColors.secondaryText,
                            ),
                          ),
                          title: Text(text),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.close,
                              size: 18,
                              color: AppColors.secondaryText,
                            ),
                            onPressed: () => appState.removeRecentSearch(text),
                          ),
                          onTap: () {
                            _controller.text = text;
                            setState(() => _query = text);
                          },
                        ),
                      ),
                  ],
                )
              : ListView(
                  children: [
                    if (matchingPeople.isEmpty && matchingPosts.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(
                          child: Text(
                            'No results found.',
                            style: TextStyle(color: AppColors.secondaryText),
                          ),
                        ),
                      ),
                    if (matchingPeople.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 12, 16, 6),
                        child: Text(
                          'People',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ...matchingPeople.map(
                        (person) => ListTile(
                          leading: CircleAvatar(
                            backgroundColor: person.color,
                            child: Text(
                              person.initials,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          title: Text(person.name),
                          subtitle: Text('${person.mutualFriends} mutual friends'),
                          onTap: () {
                            appState.addRecentSearch(person.name);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProfileScreen(person: person),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                    if (matchingPosts.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 12, 16, 6),
                        child: Text(
                          'Posts',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ...matchingPosts.map((post) => PostCard(post: post)),
                    ],
                  ],
                ),
        );
      },
    );
  }
}
