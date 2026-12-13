import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';
import 'messenger_screen.dart';
import 'profile_screen.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  // null = default (Requests + Suggestions), 'suggestions', 'friends'
  String? _selectedFilter;
  bool _isSearching = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<FriendPerson> _filterByQuery(List<FriendPerson> list) {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return list;
    return list.where((p) => p.name.toLowerCase().contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final appState = AppState.instance;
        final requests = _filterByQuery(appState.friendRequests);
        final suggestions = _filterByQuery(appState.friendSuggestions);
        final yourFriends = _filterByQuery(appState.friends);

        return Scaffold(
          backgroundColor: AppColors.cardWhite,
          appBar: AppBar(
            automaticallyImplyLeading: Navigator.canPop(context),
            title: _isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    onChanged: (v) => setState(() => _searchQuery = v),
                    decoration: const InputDecoration(
                      hintText: 'Search friends...',
                      border: InputBorder.none,
                    ),
                  )
                : const Text(
                    'Friends',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
            actions: [
              IconButton(
                icon: Icon(_isSearching ? Icons.close : Icons.search),
                onPressed: () {
                  setState(() {
                    _isSearching = !_isSearching;
                    if (!_isSearching) {
                      _searchQuery = '';
                      _searchController.clear();
                    }
                  });
                },
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(14),
            children: [
              Row(
                children: [
                  _filterPill(
                    label: 'Suggestions',
                    selected: _selectedFilter == 'suggestions',
                    onTap: () {
                      setState(() {
                        _selectedFilter = _selectedFilter == 'suggestions'
                            ? null
                            : 'suggestions';
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  _filterPill(
                    label: 'Your friends',
                    selected: _selectedFilter == 'friends',
                    onTap: () {
                      setState(() {
                        _selectedFilter =
                            _selectedFilter == 'friends' ? null : 'friends';
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(height: 1),
              const SizedBox(height: 14),

              if (_selectedFilter == 'friends') ...[
                Text(
                  'Your Friends (${yourFriends.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                if (yourFriends.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'No friends match your search.',
                      style: TextStyle(color: AppColors.secondaryText),
                    ),
                  )
                else
                  ...yourFriends.map(
                    (person) => _friendRow(
                      person: person,
                      subtitle: '${person.mutualFriends} mutual friends',
                      primaryLabel: 'Message',
                      secondaryLabel: 'Unfriend',
                      onPrimary: () {
                        final thread = appState.getOrCreateChatWith(person);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ChatDetailScreen(chatId: thread.id),
                          ),
                        );
                      },
                      onSecondary: () {
                        appState.unfriend(person.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Removed ${person.name} from friends.',
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ] else ...[
                if (_selectedFilter == null) ...[
                  Row(
                    children: [
                      const Text(
                        'Friend Requests',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${requests.length}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (requests.isEmpty)
                    const Padding(
                      padding: EdgeInsets.only(bottom: 10),
                      child: Text(
                        'No pending friend requests.',
                        style: TextStyle(color: AppColors.secondaryText),
                      ),
                    )
                  else
                    ...requests.map(
                      (person) => _friendRow(
                        person: person,
                        subtitle: '${person.mutualFriends} mutual friends',
                        primaryLabel: 'Confirm',
                        secondaryLabel: 'Delete',
                        onPrimary: () {
                          appState.confirmFriendRequest(person.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'You are now friends with ${person.name}!',
                              ),
                            ),
                          );
                        },
                        onSecondary: () {
                          appState.deleteFriendRequest(person.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Deleted request from ${person.name}.',
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  const Divider(height: 24),
                ],

                const Text(
                  'People You May Know',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                if (suggestions.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      'No more suggestions right now.',
                      style: TextStyle(color: AppColors.secondaryText),
                    ),
                  )
                else
                  ...suggestions.map(
                    (person) => _friendRow(
                      person: person,
                      subtitle: person.requestSent
                          ? 'Friend request sent'
                          : '${person.mutualFriends} mutual friends',
                      primaryLabel:
                          person.requestSent ? 'Cancel' : 'Add Friend',
                      secondaryLabel: 'Remove',
                      primaryIsMuted: person.requestSent,
                      onPrimary: () {
                        appState.toggleAddFriendSuggestion(person.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              person.requestSent
                                  ? 'Friend request sent to ${person.name}.'
                                  : 'Cancelled request to ${person.name}.',
                            ),
                          ),
                        );
                      },
                      onSecondary: () {
                        appState.removeFriendSuggestion(person.id);
                      },
                    ),
                  ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _filterPill({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: selected ? AppColors.primaryBlue : AppColors.primaryText,
        ),
      ),
      selected: selected,
      showCheckmark: false,
      selectedColor: AppColors.unreadBlue,
      backgroundColor: AppColors.buttonGray,
      side: BorderSide.none,
      onSelected: (_) => onTap(),
    );
  }

  Widget _friendRow({
    required FriendPerson person,
    required String subtitle,
    required String primaryLabel,
    required String secondaryLabel,
    required VoidCallback onPrimary,
    required VoidCallback onSecondary,
    bool primaryIsMuted = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(person: person),
                ),
              );
            },
            child: CircleAvatar(
              radius: 32,
              backgroundColor: person.color,
              child: Text(
                person.initials,
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProfileScreen(person: person),
                      ),
                    );
                  },
                  child: Text(
                    person.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: primaryIsMuted
                              ? AppColors.buttonGray
                              : AppColors.primaryBlue,
                          foregroundColor: primaryIsMuted
                              ? AppColors.primaryText
                              : Colors.white,
                        ),
                        onPressed: onPrimary,
                        child: Text(primaryLabel),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.buttonGray,
                          foregroundColor: AppColors.primaryText,
                        ),
                        onPressed: onSecondary,
                        child: Text(secondaryLabel),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
