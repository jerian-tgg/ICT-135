import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';

class MessengerScreen extends StatefulWidget {
  const MessengerScreen({super.key});

  @override
  State<MessengerScreen> createState() => _MessengerScreenState();
}

class _MessengerScreenState extends State<MessengerScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openChat(ChatThread thread) {
    ScaffoldMessenger.of(context).clearSnackBars();
    AppState.instance.markChatRead(thread.id);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChatDetailScreen(chatId: thread.id)),
    );
  }

  void _showNewChatPicker() {
    final friends = AppState.instance.friends;
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'New Message',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              if (friends.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No friends available to message.'),
                )
              else
                ...friends.map(
                  (person) => ListTile(
                    leading: CircleAvatar(
                      backgroundColor: person.color,
                      child: Text(
                        person.initials,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(person.name),
                    onTap: () {
                      Navigator.pop(ctx);
                      final thread =
                          AppState.instance.getOrCreateChatWith(person);
                      _openChat(thread);
                    },
                  ),
                ),
            ],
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
        final lower = _searchQuery.trim().toLowerCase();

        final filteredChats = lower.isEmpty
            ? appState.chats
            : appState.chats
                .where(
                  (c) =>
                      c.name.toLowerCase().contains(lower) ||
                      c.lastMessagePreview.toLowerCase().contains(lower),
                )
                .toList();

        final onlineChats =
            filteredChats.where((c) => c.isOnline).toList();

        return Scaffold(
          backgroundColor: AppColors.cardWhite,
          appBar: AppBar(
            title: const Text(
              'Chats',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.camera_alt),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Camera is unavailable in demo mode.'),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: _showNewChatPicker,
              ),
            ],
          ),
          body: ListView(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(14),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: AppColors.scaffoldBg,
                    contentPadding: EdgeInsets.zero,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // Active Friends Row
              if (onlineChats.isNotEmpty)
                SizedBox(
                  height: 86,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    itemCount: onlineChats.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 14),
                    itemBuilder: (_, index) {
                      final thread = onlineChats[index];
                      return _activeFriend(
                        thread: thread,
                        onTap: () => _openChat(thread),
                      );
                    },
                  ),
                ),

              // Chat Threads
              if (filteredChats.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(
                    child: Text(
                      'No matching chats.',
                      style: TextStyle(color: AppColors.secondaryText),
                    ),
                  ),
                )
              else
                ...filteredChats.map(
                  (thread) => _chatTile(
                    thread: thread,
                    onTap: () => _openChat(thread),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _activeFriend({
    required ChatThread thread,
    required VoidCallback onTap,
  }) {
    final firstName = thread.name.split(' ').first;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: thread.color,
                child: Text(
                  thread.initials,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const Positioned(
                right: 0,
                bottom: 0,
                child: CircleAvatar(
                  radius: 7,
                  backgroundColor: AppColors.cardWhite,
                  child: CircleAvatar(
                    radius: 5,
                    backgroundColor: AppColors.onlineGreen,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(firstName, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _chatTile({
    required ChatThread thread,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: thread.color,
            child: Text(
              thread.initials,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          if (thread.isOnline)
            const Positioned(
              right: 0,
              bottom: 0,
              child: CircleAvatar(
                radius: 6,
                backgroundColor: AppColors.cardWhite,
                child: CircleAvatar(
                  radius: 4.5,
                  backgroundColor: AppColors.onlineGreen,
                ),
              ),
            ),
        ],
      ),
      title: Text(
        thread.name,
        style: TextStyle(
          fontWeight: thread.isUnread ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      subtitle: Text(
        '${thread.lastMessagePreview} · ${thread.lastTime}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontWeight: thread.isUnread ? FontWeight.w600 : FontWeight.normal,
          color: thread.isUnread
              ? AppColors.primaryText
              : AppColors.secondaryText,
        ),
      ),
      trailing: thread.isUnread
          ? const CircleAvatar(
              radius: 5,
              backgroundColor: AppColors.primaryBlue,
            )
          : const Icon(
              Icons.check_circle_outline,
              size: 16,
              color: AppColors.divider,
            ),
    );
  }
}

class ChatDetailScreen extends StatefulWidget {
  final String chatId;

  const ChatDetailScreen({super.key, required this.chatId});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage([String? preset]) {
    final text = preset ?? _messageController.text;
    if (text.trim().isEmpty) return;
    AppState.instance.sendChatMessage(widget.chatId, text);
    if (preset == null) {
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final thread = AppState.instance.chats.firstWhere(
          (c) => c.id == widget.chatId,
        );

        return Scaffold(
          backgroundColor: AppColors.cardWhite,
          appBar: AppBar(
            titleSpacing: 0,
            title: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: thread.color,
                  child: Text(
                    thread.initials,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      thread.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      thread.isOnline ? 'Active now' : 'Offline',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          body: Column(
            children: [
              const Divider(height: 1),
              Expanded(
                child: thread.messages.isEmpty
                    ? Center(
                        child: Text(
                          'Start a conversation with ${thread.name}!',
                          style: const TextStyle(
                            color: AppColors.secondaryText,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(14),
                        itemCount: thread.messages.length,
                        itemBuilder: (_, index) {
                          final msg = thread.messages[index];
                          return Align(
                            alignment: msg.isMe
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              constraints: BoxConstraints(
                                maxWidth:
                                    MediaQuery.of(context).size.width * 0.72,
                              ),
                              decoration: BoxDecoration(
                                color: msg.isMe
                                    ? AppColors.primaryBlue
                                    : AppColors.scaffoldBg,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    msg.text,
                                    style: TextStyle(
                                      color: msg.isMe
                                          ? Colors.white
                                          : AppColors.primaryText,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    msg.time,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: msg.isMe
                                          ? Colors.white70
                                          : AppColors.secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
              const Divider(height: 1),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _sendMessage(),
                          decoration: InputDecoration(
                            hintText: 'Message',
                            filled: true,
                            fillColor: AppColors.scaffoldBg,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      IconButton(
                        tooltip: 'Send like',
                        icon: const Icon(
                          Icons.thumb_up,
                          color: AppColors.primaryBlue,
                        ),
                        onPressed: () => _sendMessage('👍'),
                      ),
                      IconButton(
                        tooltip: 'Send message',
                        icon: const Icon(
                          Icons.send,
                          color: AppColors.primaryBlue,
                        ),
                        onPressed: () => _sendMessage(),
                      ),
                    ],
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
