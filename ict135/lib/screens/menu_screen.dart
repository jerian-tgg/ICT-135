import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../services/auth_service.dart';
import '../theme/app_colors.dart';
import '../widgets/post_card.dart';
import 'friends_screen.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'watch_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  void _showSettingsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return AnimatedBuilder(
          animation: AppState.instance,
          builder: (context, _) {
            final appState = AppState.instance;
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Settings & Privacy',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Push notifications'),
                      subtitle: const Text('Alerts for likes and comments'),
                      value: appState.pushNotificationsEnabled,
                      onChanged: (v) =>
                          appState.updateSettings(pushNotifications: v),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Active status'),
                      subtitle: const Text('Show when you are online in Chats'),
                      value: appState.activeStatusEnabled,
                      onChanged: (v) =>
                          appState.updateSettings(activeStatus: v),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Private account'),
                      subtitle: const Text('Only friends can view your posts'),
                      value: appState.privateAccountEnabled,
                      onChanged: (v) =>
                          appState.updateSettings(privateAccount: v),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const _ReportProblemDialog(),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Help Center'),
          content: const Text(
            'Need help using the app?\n\n'
            '• Create posts and stories from the Home tab.\n'
            '• Manage friend requests in the Friends tab.\n'
            '• Save posts or videos to view them later under Saved.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const shortcuts = [
      (Icons.history, 'Memories', AppColors.primaryBlue),
      (Icons.bookmark, 'Saved', Colors.purple),
      (Icons.groups, 'Groups', AppColors.primaryBlue),
      (Icons.ondemand_video, 'Video', Colors.cyan),
      (Icons.storefront, 'Marketplace', Colors.blue),
      (Icons.people, 'Friends', Colors.indigo),
      (Icons.dynamic_feed, 'Feeds', Colors.green),
      (Icons.event, 'Events', Colors.redAccent),
    ];

    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final appState = AppState.instance;

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.scaffoldBg,
            title: const Text(
              'Menu',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () => _showSettingsSheet(context),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(14),
            children: [
              // Profile Shortcut Card
              Card(
                color: AppColors.cardWhite,
                elevation: 0,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryBlue,
                    child: Text(
                      appState.currentUserInitials,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(
                    appState.currentUserName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text('See your profile'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfileScreen()),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),

              // 2-Column Shortcuts Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: shortcuts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 2.2,
                ),
                itemBuilder: (_, index) {
                  final (icon, label, color) = shortcuts[index];
                  return InkWell(
                    onTap: () {
                      if (label == 'Video') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const WatchScreen(),
                          ),
                        );
                      } else if (label == 'Friends') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FriendsScreen(),
                          ),
                        );
                      } else if (label == 'Saved') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const _SavedItemsScreen(),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => _ShortcutCollectionScreen(
                              title: label,
                              icon: icon,
                              accentColor: color,
                            ),
                          ),
                        );
                      }
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.cardWhite,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(icon, color: color),
                          const SizedBox(height: 4),
                          Text(
                            label,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // Expandable Tiles
              ExpansionTile(
                leading: const Icon(Icons.help_outline),
                title: const Text('Help & support'),
                children: [
                  ListTile(
                    title: const Text('Help Center'),
                    onTap: () => _showHelpDialog(context),
                  ),
                  ListTile(
                    title: const Text('Report a problem'),
                    onTap: () => _showReportDialog(context),
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Settings & privacy'),
                children: [
                  ListTile(
                    title: const Text('Settings'),
                    onTap: () => _showSettingsSheet(context),
                  ),
                  ListTile(
                    title: const Text('Privacy shortcuts'),
                    onTap: () => _showSettingsSheet(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Log Out Button
              SizedBox(
                height: 44,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.buttonGray,
                    foregroundColor: AppColors.primaryText,
                  ),
                  onPressed: () {
                    AuthService.logout();
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                      (_) => false,
                    );
                  },
                  child: const Text(
                    'Log out',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SavedItemsScreen extends StatelessWidget {
  const _SavedItemsScreen();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final savedPosts = AppState.instance.savedPosts;
        final savedVideos = AppState.instance.savedVideos;
        final isEmpty = savedPosts.isEmpty && savedVideos.isEmpty;

        return Scaffold(
          appBar: AppBar(title: const Text('Saved')),
          body: isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'No saved items yet.\nTap the ⋯ menu on any post or video to save it here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.secondaryText),
                    ),
                  ),
                )
              : ListView(
                  children: [
                    if (savedPosts.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 12, 16, 6),
                        child: Text(
                          'Saved Posts',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ...savedPosts.map((p) => PostCard(post: p)),
                    ],
                    if (savedVideos.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 12, 16, 6),
                        child: Text(
                          'Saved Videos',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ...savedVideos.map(
                        (v) => Card(
                          color: AppColors.cardWhite,
                          elevation: 0,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: v.color,
                              child: Text(
                                v.initials,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(v.title),
                            subtitle: Text('${v.pageName} · ${v.duration}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.bookmark_remove),
                              onPressed: () =>
                                  AppState.instance.toggleSaveVideo(v.id),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
        );
      },
    );
  }
}

class _ShortcutCollectionScreen extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color accentColor;

  const _ShortcutCollectionScreen({
    required this.title,
    required this.icon,
    required this.accentColor,
  });

  @override
  State<_ShortcutCollectionScreen> createState() =>
      _ShortcutCollectionScreenState();
}

class _ShortcutCollectionScreenState extends State<_ShortcutCollectionScreen> {
  final Set<int> _selectedIndices = {};

  List<(String, String, String, String)> _itemsForTitle() {
    switch (widget.title) {
      case 'Memories':
        return const [
          ('1 year ago today', 'First day building Flutter apps!', 'Share', 'Shared'),
          ('2 years ago today', 'Beach weekend with classmates.', 'Share', 'Shared'),
        ];
      case 'Groups':
        return const [
          ('Flutter Developers PH', '14.2K members · 12 posts/day', 'Join', 'Joined'),
          ('Campus Photography Club', '2.1K members · 4 posts/day', 'Join', 'Joined'),
          ('UI/UX Design Study Group', '8.5K members · 9 posts/day', 'Join', 'Joined'),
        ];
      case 'Marketplace':
        return const [
          ('Mechanical Keyboard · \$45', 'San Francisco · Like new', 'Save', 'Saved'),
          ('USB-C Monitor Stand · \$28', 'Oakland · Good condition', 'Save', 'Saved'),
          ('Wireless Mouse · \$20', 'San Jose · Barely used', 'Save', 'Saved'),
        ];
      case 'Events':
        return const [
          ('Flutter Study Jam', 'Sat, 2:00 PM · Student Center', 'Interested', 'Going'),
          ('Coffee & Code Meetup', 'Sun, 10:00 AM · Downtown Cafe', 'Interested', 'Going'),
        ];
      default: // Feeds
        return const [
          ('Favorites Feed', 'See recent posts from your closest friends.', 'Follow', 'Following'),
          ('Recent Posts', 'Chronological view of all feed updates.', 'Follow', 'Following'),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _itemsForTitle();
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: items.length,
        itemBuilder: (_, index) {
          final (title, subtitle, actionLabel, activeLabel) = items[index];
          final active = _selectedIndices.contains(index);
          return Card(
            color: AppColors.cardWhite,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: widget.accentColor.withAlpha(30),
                child: Icon(widget.icon, color: widget.accentColor),
              ),
              title: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(subtitle),
              trailing: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor:
                      active ? AppColors.buttonGray : AppColors.primaryBlue,
                  foregroundColor:
                      active ? AppColors.primaryText : Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    if (active) {
                      _selectedIndices.remove(index);
                    } else {
                      _selectedIndices.add(index);
                    }
                  });
                },
                child: Text(active ? activeLabel : actionLabel),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ReportProblemDialog extends StatefulWidget {
  const _ReportProblemDialog();

  @override
  State<_ReportProblemDialog> createState() => _ReportProblemDialogState();
}

class _ReportProblemDialogState extends State<_ReportProblemDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Report a problem'),
      content: TextField(
        controller: _controller,
        maxLines: 3,
        decoration: const InputDecoration(
          hintText: 'Describe what went wrong...',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
          ),
          onPressed: () {
            if (_controller.text.trim().isEmpty) return;
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Thanks! Your report has been submitted.'),
              ),
            );
          },
          child: const Text('Submit'),
        ),
      ],
    );
  }
}
