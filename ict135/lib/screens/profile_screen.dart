import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/post_card.dart';
import 'messenger_screen.dart';

class ProfileScreen extends StatelessWidget {
  final FriendPerson? person;

  const ProfileScreen({super.key, this.person});

  void _showEditProfileDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const _EditProfileDialog(),
    );
  }

  void _cycleCoverColor(BuildContext context) {
    final palette = <Color>[
      Colors.blue.shade200,
      Colors.teal.shade200,
      Colors.purple.shade200,
      Colors.orange.shade200,
      Colors.pink.shade200,
    ];
    final currentIdx = palette.indexOf(AppState.instance.coverColor);
    final nextColor = palette[(currentIdx + 1) % palette.length];
    AppState.instance.updateCoverColor(nextColor);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cover color updated!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final appState = AppState.instance;
        final isOwnProfile = person == null;
        final displayName =
            isOwnProfile ? appState.currentUserName : person!.name;
        final displayInitials =
            isOwnProfile ? appState.currentUserInitials : person!.initials;
        final avatarColor =
            isOwnProfile ? AppColors.primaryBlue : person!.color;
        final coverColor =
            isOwnProfile ? appState.coverColor : person!.color.withAlpha(90);
        final bioText = isOwnProfile ? appState.bio : person!.bio;
        final cityText = isOwnProfile ? appState.city : person!.city;
        final workText = isOwnProfile ? appState.workplace : person!.workplace;

        final profilePosts = isOwnProfile
            ? appState.ownPosts
            : appState.posts
                .where((p) => p.authorName == person!.name)
                .toList();

        final displayedFriends = appState.friends.take(6).toList();
        final isAlreadyFriend = person != null &&
            appState.friends.any((f) => f.id == person!.id);

        return Scaffold(
          appBar: AppBar(title: Text(displayName)),
          body: ListView(
            children: [
              Container(
                color: AppColors.cardWhite,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Cover Photo + Overlapping Avatar
                    SizedBox(
                      height: 220,
                      child: Stack(
                        children: [
                          GestureDetector(
                            onTap: isOwnProfile
                                ? () => _cycleCoverColor(context)
                                : null,
                            child: Container(
                              height: 165,
                              width: double.infinity,
                              color: coverColor,
                              alignment: Alignment.bottomRight,
                              padding: const EdgeInsets.all(10),
                              child: isOwnProfile
                                  ? const CircleAvatar(
                                      radius: 16,
                                      backgroundColor: AppColors.cardWhite,
                                      child: Icon(
                                        Icons.camera_alt,
                                        size: 16,
                                        color: AppColors.primaryText,
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                          Positioned(
                            left: 16,
                            bottom: 0,
                            child: Stack(
                              children: [
                                CircleAvatar(
                                  radius: 56,
                                  backgroundColor: AppColors.cardWhite,
                                  child: CircleAvatar(
                                    radius: 52,
                                    backgroundColor: avatarColor,
                                    child: Text(
                                      displayInitials,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                if (isOwnProfile)
                                  Positioned(
                                    right: 2,
                                    bottom: 2,
                                    child: GestureDetector(
                                      onTap: () =>
                                          _showEditProfileDialog(context),
                                      child: const CircleAvatar(
                                        radius: 16,
                                        backgroundColor: AppColors.buttonGray,
                                        child: Icon(
                                          Icons.camera_alt,
                                          size: 16,
                                          color: AppColors.primaryText,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            bioText,
                            style: const TextStyle(
                              color: AppColors.secondaryText,
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (isOwnProfile)
                            Row(
                              children: [
                                Expanded(
                                  child: FilledButton(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.primaryBlue,
                                    ),
                                    onPressed: () =>
                                        showCreateStoryDialog(context),
                                    child: const Text('+ Add to story'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: FilledButton(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.buttonGray,
                                      foregroundColor: AppColors.primaryText,
                                    ),
                                    onPressed: () =>
                                        _showEditProfileDialog(context),
                                    child: const Text('Edit profile'),
                                  ),
                                ),
                              ],
                            )
                          else
                            Row(
                              children: [
                                Expanded(
                                  child: FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.primaryBlue,
                                    ),
                                    onPressed: () {
                                      final thread =
                                          appState.getOrCreateChatWith(person!);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => ChatDetailScreen(
                                            chatId: thread.id,
                                          ),
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.message, size: 18),
                                    label: const Text('Message'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: FilledButton(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.buttonGray,
                                      foregroundColor: AppColors.primaryText,
                                    ),
                                    onPressed: () {
                                      if (isAlreadyFriend) {
                                        appState.unfriend(person!.id);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Removed ${person!.name} from friends.',
                                            ),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Friend request sent to ${person!.name}.',
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    child: Text(
                                      isAlreadyFriend
                                          ? 'Unfriend'
                                          : 'Add Friend',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),

                    const Divider(height: 1),

                    // Details Section
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Details',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _DetailItem(Icons.home, 'Lives in $cityText'),
                          _DetailItem(Icons.work, 'Worked at $workText'),
                          _DetailItem(
                            Icons.people,
                            isOwnProfile
                                ? '${appState.friends.length} friends · Followed by 1,240 people'
                                : '${person!.mutualFriends} mutual friends',
                          ),
                        ],
                      ),
                    ),

                    if (isOwnProfile) ...[
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Text(
                                  'Friends',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '${appState.friends.length} friends',
                                  style: const TextStyle(
                                    color: AppColors.secondaryText,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            if (displayedFriends.isEmpty)
                              const Text(
                                'No friends yet.',
                                style: TextStyle(
                                  color: AppColors.secondaryText,
                                ),
                              )
                            else
                              GridView.count(
                                crossAxisCount: 3,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                childAspectRatio: 0.8,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: displayedFriends
                                    .map((f) => _friendBox(context, f))
                                    .toList(),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 8),

              if (profilePosts.isEmpty)
                Container(
                  color: AppColors.cardWhite,
                  padding: const EdgeInsets.all(24),
                  alignment: Alignment.center,
                  child: const Text(
                    'No posts yet.',
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                )
              else
                ...profilePosts.map((post) => PostCard(post: post)),
            ],
          ),
        );
      },
    );
  }

  Widget _friendBox(BuildContext context, FriendPerson friend) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProfileScreen(person: friend)),
        );
      },
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: friend.color,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                friend.initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            friend.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailItem(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.secondaryText),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog();

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _bioController;
  late final TextEditingController _cityController;
  late final TextEditingController _workController;
  late Color _selectedCover;

  final _coverOptions = <Color>[
    Colors.blue.shade200,
    Colors.indigo.shade200,
    Colors.teal.shade200,
    Colors.amber.shade200,
    Colors.pink.shade200,
  ];

  @override
  void initState() {
    super.initState();
    final appState = AppState.instance;
    _bioController = TextEditingController(text: appState.bio);
    _cityController = TextEditingController(text: appState.city);
    _workController = TextEditingController(text: appState.workplace);
    _selectedCover = appState.coverColor;
  }

  @override
  void dispose() {
    _bioController.dispose();
    _cityController.dispose();
    _workController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _bioController,
              decoration: const InputDecoration(labelText: 'Bio'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(labelText: 'Lives in'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _workController,
              decoration: const InputDecoration(labelText: 'Worked at'),
            ),
            const SizedBox(height: 14),
            const Text(
              'Cover Color',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _coverOptions.map((c) {
                final selected = c == _selectedCover;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCover = c),
                  child: CircleAvatar(
                    radius: selected ? 17 : 14,
                    backgroundColor: c,
                    child: selected
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.primaryText,
                          )
                        : null,
                  ),
                );
              }).toList(),
            ),
          ],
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
            AppState.instance.updateProfile(
              newBio: _bioController.text,
              newCity: _cityController.text,
              newWorkplace: _workController.text,
              newCoverColor: _selectedCover,
            );
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile updated!')),
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
