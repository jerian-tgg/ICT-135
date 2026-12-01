import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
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

    return Scaffold(
      body: pages[_tabIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabIndex,
        onTap: (i) => setState(() => _tabIndex = i),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.cardWhite,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.secondaryText,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Friends'),
          BottomNavigationBarItem(icon: Icon(Icons.ondemand_video), label: 'Video'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    );
  }
}

class _HomeFeedTab extends StatelessWidget {
  const _HomeFeedTab();

  @override
  Widget build(BuildContext context) {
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
              MaterialPageRoute(builder: (_) => const _SimpleSearchScreen()),
            );
          }),
          _circleButton(Icons.message, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MessengerScreen()),
            );
          }),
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
                      MaterialPageRoute(builder: (_) => const ProfileScreen()),
                    );
                  },
                  child: const CircleAvatar(
                    backgroundColor: AppColors.primaryBlue,
                    child: Text('AR', style: TextStyle(color: Colors.white)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CreatePostScreen()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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

          // Stories Row (copy-paste _storyCard to add more)
          Container(
            color: AppColors.cardWhite,
            height: 170,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _createStoryCard(context),
                const SizedBox(width: 8),
                _storyCard(name: 'Maya Lin', initials: 'ML', color: Colors.indigo),
                const SizedBox(width: 8),
                _storyCard(name: 'Daniel Brooks', initials: 'DB', color: Colors.teal),
                const SizedBox(width: 8),
                _storyCard(name: 'Maya Lin', initials: 'ML', color: Colors.indigo),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Posts Feed (copy-paste _postCard to add more)
          _postCard(
            context,
            name: 'Maya Lin',
            initials: 'ML',
            color: Colors.indigo,
            time: '15m',
            caption: 'Sunny afternoon walk by the bay!',
            photoColor: Colors.lightBlue.shade100,
            likes: '24',
            comments: '5 comments · 2 shares',
          ),
          _postCard(
            context,
            name: 'Daniel Brooks',
            initials: 'DB',
            color: Colors.teal,
            time: '2h',
            caption: 'Working on a new Flutter UI project today.',
            likes: '18',
            comments: '3 comments · 1 share',
          ),
        ],
      ),
    );
  }

  Widget _createStoryCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CreatePostScreen()),
        );
      },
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
                child: const Icon(Icons.person, size: 38, color: AppColors.secondaryText),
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
                  Text('Create Story', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _storyCard({
    required String name,
    required String initials,
    required Color color,
  }) {
    return Container(
      width: 105,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.cardWhite,
            child: Text(initials, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
          ),
          Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _postCard(
    BuildContext context, {
    required String name,
    required String initials,
    required Color color,
    required String time,
    required String caption,
    Color? photoColor,
    required String likes,
    required String comments,
  }) {
    return Container(
      color: AppColors.cardWhite,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            dense: true,
            leading: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
              child: CircleAvatar(
                backgroundColor: color,
                child: Text(initials, style: const TextStyle(color: Colors.white)),
              ),
            ),
            title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('$time · Public', style: const TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: Text(caption, style: const TextStyle(fontSize: 15)),
          ),
          if (photoColor != null)
            Container(
              height: 180,
              width: double.infinity,
              color: photoColor,
              alignment: Alignment.center,
              child: const Icon(Icons.photo, size: 42, color: AppColors.secondaryText),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                const Icon(Icons.thumb_up, size: 15, color: AppColors.primaryBlue),
                const SizedBox(width: 4),
                Text(likes, style: const TextStyle(color: AppColors.secondaryText, fontSize: 13)),
                const Spacer(),
                Text(comments, style: const TextStyle(color: AppColors.secondaryText, fontSize: 13)),
              ],
            ),
          ),
          const Divider(height: 1),
          Row(
            children: [
              _postAction(Icons.thumb_up_outlined, 'Like'),
              _postAction(Icons.comment_outlined, 'Comment'),
              _postAction(Icons.share_outlined, 'Share'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _postAction(IconData icon, String label) {
    return Expanded(
      child: TextButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 18, color: AppColors.secondaryText),
        label: Text(label, style: const TextStyle(color: AppColors.secondaryText)),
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

class _SimpleSearchScreen extends StatelessWidget {
  const _SimpleSearchScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardWhite,
      appBar: AppBar(
        title: const TextField(
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search Facebook',
            border: InputBorder.none,
          ),
        ),
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: Text('Recent', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          ),
          // Copy-paste _recentSearchItem to add more
          _recentSearchItem(context, 'Maya Lin'),
          _recentSearchItem(context, 'Flutter Developers'),
        ],
      ),
    );
  }

  Widget _recentSearchItem(BuildContext context, String text) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: AppColors.buttonGray,
        child: Icon(Icons.history, color: AppColors.secondaryText),
      ),
      title: Text(text),
      trailing: const Icon(Icons.close, size: 18, color: AppColors.secondaryText),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfileScreen()),
        );
      },
    );
  }
}
