import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';

void showCommentsSheet({
  required BuildContext context,
  required String title,
  required List<CommentItem> Function() getComments,
  required ValueChanged<String> onAddComment,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.cardWhite,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => _CommentsSheetContent(
      title: title,
      getComments: getComments,
      onAddComment: onAddComment,
    ),
  );
}

class _CommentsSheetContent extends StatefulWidget {
  final String title;
  final List<CommentItem> Function() getComments;
  final ValueChanged<String> onAddComment;

  const _CommentsSheetContent({
    required this.title,
    required this.getComments,
    required this.onAddComment,
  });

  @override
  State<_CommentsSheetContent> createState() => _CommentsSheetContentState();
}

class _CommentsSheetContentState extends State<_CommentsSheetContent> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onAddComment(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final comments = widget.getComments();
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SizedBox(
            height: 420,
            child: Column(
              children: [
                const SizedBox(height: 8),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.divider,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Text(
                        '${widget.title} (${comments.length})',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: comments.isEmpty
                      ? const Center(
                          child: Text(
                            'No comments yet. Be the first to comment!',
                            style: TextStyle(color: AppColors.secondaryText),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: comments.length,
                          itemBuilder: (_, index) {
                            final c = comments[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 18,
                                    backgroundColor: c.authorColor,
                                    child: Text(
                                      c.authorInitials,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.scaffoldBg,
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                c.authorName,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 13,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(c.text),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 3,
                                          ),
                                          child: Text(
                                            c.time,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: AppColors.secondaryText,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 8, 12),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.primaryBlue,
                        child: Text(
                          AppState.instance.currentUserInitials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _submit(),
                          decoration: InputDecoration(
                            hintText: 'Write a comment...',
                            filled: true,
                            fillColor: AppColors.scaffoldBg,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.send,
                          color: AppColors.primaryBlue,
                        ),
                        onPressed: _submit,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

void showCreateStoryDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (_) => const _CreateStoryDialog(),
  );
}

class _CreateStoryDialog extends StatefulWidget {
  const _CreateStoryDialog();

  @override
  State<_CreateStoryDialog> createState() => _CreateStoryDialogState();
}

class _CreateStoryDialogState extends State<_CreateStoryDialog> {
  final TextEditingController _controller = TextEditingController();
  final _palette = const <Color>[
    AppColors.primaryBlue,
    Colors.indigo,
    Colors.teal,
    Colors.deepPurple,
    Colors.pink,
    Colors.deepOrange,
  ];
  Color _selectedColor = AppColors.primaryBlue;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Story'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            height: 120,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _selectedColor,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: _controller,
              maxLines: 3,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              decoration: const InputDecoration(
                hintText: 'Share a quick update...',
                hintStyle: TextStyle(color: Colors.white70),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: _palette.map((c) {
              final active = c == _selectedColor;
              return GestureDetector(
                onTap: () => setState(() => _selectedColor = c),
                child: CircleAvatar(
                  radius: active ? 16 : 13,
                  backgroundColor: c,
                  child: active
                      ? const Icon(
                          Icons.check,
                          size: 16,
                          color: Colors.white,
                        )
                      : null,
                ),
              );
            }).toList(),
          ),
        ],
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
            final text = _controller.text.trim();
            if (text.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please enter text for your story.'),
                ),
              );
              return;
            }
            AppState.instance.addStory(text: text, color: _selectedColor);
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Story added!')),
            );
          },
          child: const Text('Share'),
        ),
      ],
    );
  }
}

class PostCard extends StatelessWidget {
  final PostItem post;
  final VoidCallback? onAuthorTap;

  const PostCard({
    super.key,
    required this.post,
    this.onAuthorTap,
  });

  @override
  Widget build(BuildContext context) {
    final appState = AppState.instance;
    final displayName =
        post.isOwnPost ? appState.currentUserName : post.authorName;
    final displayInitials =
        post.isOwnPost ? appState.currentUserInitials : post.authorInitials;

    final metaParts = <String>[];
    if (post.feeling != null && post.feeling!.isNotEmpty) {
      metaParts.add('feeling ${post.feeling}');
    }
    if (post.taggedFriend != null && post.taggedFriend!.isNotEmpty) {
      metaParts.add('with ${post.taggedFriend}');
    }
    if (post.location != null && post.location!.isNotEmpty) {
      metaParts.add('at ${post.location}');
    }

    final commentLabel = post.comments.length == 1
        ? '1 comment'
        : '${post.comments.length} comments';
    final shareLabel =
        post.sharesCount == 1 ? '1 share' : '${post.sharesCount} shares';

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
              onTap: onAuthorTap,
              child: CircleAvatar(
                backgroundColor: post.authorColor,
                child: Text(
                  displayInitials,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
            title: GestureDetector(
              onTap: onAuthorTap,
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 15,
                  ),
                  children: [
                    TextSpan(
                      text: displayName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    if (metaParts.isNotEmpty)
                      TextSpan(
                        text: ' is ${metaParts.join(' · ')}',
                        style: const TextStyle(
                          fontWeight: FontWeight.normal,
                          color: AppColors.secondaryText,
                          fontSize: 13,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            subtitle: Text(
              '${post.time} · ${post.audience}',
              style: const TextStyle(fontSize: 12),
            ),
            trailing: PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz),
              onSelected: (value) {
                if (value == 'save') {
                  appState.toggleSavePost(post.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        post.isSaved
                            ? 'Post saved to your Saved items.'
                            : 'Removed from Saved items.',
                      ),
                    ),
                  );
                } else if (value == 'delete') {
                  appState.deletePost(post.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Post deleted.')),
                  );
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: 'save',
                  child: Row(
                    children: [
                      Icon(
                        post.isSaved ? Icons.bookmark : Icons.bookmark_border,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(post.isSaved ? 'Unsave post' : 'Save post'),
                    ],
                  ),
                ),
                if (post.isOwnPost)
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete_outline, size: 20, color: Colors.red),
                        SizedBox(width: 10),
                        Text('Delete post', style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          if (post.caption.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: Text(post.caption, style: const TextStyle(fontSize: 15)),
            ),
          if (post.photoColor != null)
            Container(
              height: 180,
              width: double.infinity,
              color: post.photoColor,
              alignment: Alignment.center,
              child: const Icon(
                Icons.photo,
                size: 42,
                color: AppColors.secondaryText,
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  size: 15,
                  color: AppColors.primaryBlue,
                ),
                const SizedBox(width: 4),
                Text(
                  '${post.likesCount}',
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                Text(
                  '$commentLabel · $shareLabel',
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: () => appState.togglePostLike(post.id),
                  icon: Icon(
                    post.isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    size: 18,
                    color: post.isLiked
                        ? AppColors.primaryBlue
                        : AppColors.secondaryText,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: post.isLiked
                          ? AppColors.primaryBlue
                          : AppColors.secondaryText,
                      fontWeight:
                          post.isLiked ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {
                    showCommentsSheet(
                      context: context,
                      title: 'Comments',
                      getComments: () => post.comments,
                      onAddComment: (text) =>
                          appState.addPostComment(post.id, text),
                    );
                  },
                  icon: const Icon(
                    Icons.comment_outlined,
                    size: 18,
                    color: AppColors.secondaryText,
                  ),
                  label: const Text(
                    'Comment',
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {
                    appState.sharePost(post.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Post shared!')),
                    );
                  },
                  icon: const Icon(
                    Icons.share_outlined,
                    size: 18,
                    color: AppColors.secondaryText,
                  ),
                  label: const Text(
                    'Share',
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
