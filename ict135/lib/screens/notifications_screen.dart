import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _isSearching = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showNotificationOptions(
    BuildContext context,
    NotificationItem item,
  ) {
    final appState = AppState.instance;
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(
                  item.isUnread ? Icons.mark_email_read : Icons.mark_email_unread,
                  color: AppColors.primaryBlue,
                ),
                title: Text(
                  item.isUnread ? 'Mark as read' : 'Mark as unread',
                ),
                onTap: () {
                  appState.toggleNotificationRead(item.id);
                  Navigator.pop(ctx);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text(
                  'Remove this notification',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  appState.removeNotification(item.id);
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Notification removed.')),
                  );
                },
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
        final filtered = lower.isEmpty
            ? appState.notifications
            : appState.notifications
                .where(
                  (n) =>
                      n.name.toLowerCase().contains(lower) ||
                      n.text.toLowerCase().contains(lower),
                )
                .toList();

        final newItems = filtered.where((n) => n.isNewSection).toList();
        final earlierItems = filtered.where((n) => !n.isNewSection).toList();

        return Scaffold(
          backgroundColor: AppColors.cardWhite,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: _isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    onChanged: (v) => setState(() => _searchQuery = v),
                    decoration: const InputDecoration(
                      hintText: 'Search notifications...',
                      border: InputBorder.none,
                    ),
                  )
                : const Text(
                    'Notifications',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
            actions: [
              if (!_isSearching && appState.unreadNotificationsCount > 0)
                IconButton(
                  tooltip: 'Mark all as read',
                  icon: const Icon(Icons.done_all),
                  onPressed: () {
                    appState.markAllNotificationsRead();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('All notifications marked as read.'),
                      ),
                    );
                  },
                ),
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
          body: filtered.isEmpty
              ? const Center(
                  child: Text(
                    'No notifications found.',
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                )
              : ListView(
                  children: [
                    if (newItems.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 8, 16, 6),
                        child: Text(
                          'New',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ...newItems.map((n) => _notificationTile(context, n)),
                    ],
                    if (earlierItems.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 16, 16, 6),
                        child: Text(
                          'Earlier',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ...earlierItems.map((n) => _notificationTile(context, n)),
                    ],
                  ],
                ),
        );
      },
    );
  }

  Widget _notificationTile(BuildContext context, NotificationItem item) {
    return Material(
      color: item.isUnread ? AppColors.unreadBlue : AppColors.cardWhite,
      child: ListTile(
        onTap: () {
          AppState.instance.markNotificationRead(item.id);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${item.name} ${item.text}')),
          );
        },
        leading: Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: item.color,
              child: Text(
                item.initials,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            Positioned(
              right: -2,
              bottom: -2,
              child: CircleAvatar(
                radius: 11,
                backgroundColor: item.badgeColor,
                child: Icon(item.badgeIcon, size: 12, color: Colors.white),
              ),
            ),
          ],
        ),
        title: RichText(
          text: TextSpan(
            style: const TextStyle(color: AppColors.primaryText, fontSize: 14),
            children: [
              TextSpan(
                text: '${item.name} ',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(text: item.text),
            ],
          ),
        ),
        subtitle: Text(
          item.time,
          style: const TextStyle(
            color: AppColors.secondaryText,
            fontSize: 12,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.more_horiz, color: AppColors.secondaryText),
          onPressed: () => _showNotificationOptions(context, item),
        ),
      ),
    );
  }
}
