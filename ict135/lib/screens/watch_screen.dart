import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/post_card.dart';
import 'profile_screen.dart';

class WatchScreen extends StatefulWidget {
  const WatchScreen({super.key});

  @override
  State<WatchScreen> createState() => _WatchScreenState();
}

class _WatchScreenState extends State<WatchScreen> {
  final _chips = const ['For You', 'Live', 'Gaming', 'Reels', 'Following'];
  String _selected = 'For You';
  String? _playingVideoId;
  bool _isMuted = false;
  bool _isSearching = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return '$count';
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppState.instance,
      builder: (context, _) {
        final appState = AppState.instance;
        final lower = _searchQuery.trim().toLowerCase();

        final filteredVideos = appState.videos.where((v) {
          final matchesCategory = switch (_selected) {
            'For You' => true,
            'Following' => v.isFollowing,
            _ => v.category == _selected,
          };
          final matchesSearch = lower.isEmpty ||
              v.title.toLowerCase().contains(lower) ||
              v.pageName.toLowerCase().contains(lower);
          return matchesCategory && matchesSearch;
        }).toList();

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: Navigator.canPop(context),
            title: _isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    onChanged: (v) => setState(() => _searchQuery = v),
                    decoration: const InputDecoration(
                      hintText: 'Search videos...',
                      border: InputBorder.none,
                    ),
                  )
                : const Text(
                    'Video',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
            actions: [
              if (!_isSearching)
                IconButton(
                  icon: const Icon(Icons.person),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfileScreen()),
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
          body: ListView(
            children: [
              Container(
                color: AppColors.cardWhite,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _chips.map((label) {
                      final active = _selected == label;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(
                            label,
                            style: TextStyle(
                              color: active
                                  ? AppColors.primaryBlue
                                  : AppColors.primaryText,
                              fontWeight:
                                  active ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          selected: active,
                          showCheckmark: false,
                          selectedColor: AppColors.unreadBlue,
                          backgroundColor: AppColors.buttonGray,
                          side: BorderSide.none,
                          onSelected: (_) => setState(() => _selected = label),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              if (filteredVideos.isEmpty)
                Container(
                  color: AppColors.cardWhite,
                  padding: const EdgeInsets.all(28),
                  alignment: Alignment.center,
                  child: const Text(
                    'No videos in this category yet.',
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                )
              else
                ...filteredVideos.map((v) => _videoCard(context, v)),
            ],
          ),
        );
      },
    );
  }

  Widget _videoCard(BuildContext context, VideoItem video) {
    final appState = AppState.instance;
    final isPlaying = _playingVideoId == video.id;
    final stats =
        '${_formatCount(video.likesCount)} likes · ${video.comments.length} comments · ${video.viewsLabel}';

    return Container(
      color: AppColors.cardWhite,
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            dense: true,
            leading: CircleAvatar(
              backgroundColor: video.color,
              child: Text(
                video.initials,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Row(
              children: [
                Flexible(
                  child: Text(
                    video.pageName,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: () {
                    appState.toggleFollowPage(video.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          video.isFollowing
                              ? 'Following ${video.pageName}'
                              : 'Unfollowed ${video.pageName}',
                        ),
                      ),
                    );
                  },
                  child: Text(
                    video.isFollowing ? '· Following' : '· Follow',
                    style: TextStyle(
                      color: video.isFollowing
                          ? AppColors.secondaryText
                          : AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            subtitle: Text(video.time),
            trailing: PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz),
              onSelected: (value) {
                if (value == 'save') {
                  appState.toggleSaveVideo(video.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        video.isSaved
                            ? 'Video saved to your Saved items.'
                            : 'Removed video from Saved items.',
                      ),
                    ),
                  );
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: 'save',
                  child: Row(
                    children: [
                      Icon(
                        video.isSaved ? Icons.bookmark : Icons.bookmark_border,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(video.isSaved ? 'Unsave video' : 'Save video'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: Text(video.title),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                _playingVideoId = isPlaying ? null : video.id;
              });
            },
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                color: isPlaying ? Colors.black : Colors.black87,
                child: Stack(
                  children: [
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.black54,
                            child: Icon(
                              isPlaying ? Icons.pause : Icons.play_arrow,
                              color: Colors.white,
                              size: 36,
                            ),
                          ),
                          if (isPlaying) ...[
                            const SizedBox(height: 8),
                            const Text(
                              'Playing...',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (isPlaying)
                      Positioned(
                        left: 10,
                        bottom: 10,
                        child: GestureDetector(
                          onTap: () => setState(() => _isMuted = !_isMuted),
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.black54,
                            child: Icon(
                              _isMuted ? Icons.volume_off : Icons.volume_up,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: video.duration == 'LIVE'
                              ? Colors.red
                              : Colors.black54,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          video.duration,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    if (isPlaying)
                      const Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: LinearProgressIndicator(
                          minHeight: 3,
                          color: AppColors.primaryBlue,
                          backgroundColor: Colors.white24,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Text(
              stats,
              style: const TextStyle(
                color: AppColors.secondaryText,
                fontSize: 13,
              ),
            ),
          ),
          const Divider(height: 1),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: () => appState.toggleVideoLike(video.id),
                  icon: Icon(
                    video.isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    size: 18,
                    color: video.isLiked
                        ? AppColors.primaryBlue
                        : AppColors.secondaryText,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: video.isLiked
                          ? AppColors.primaryBlue
                          : AppColors.secondaryText,
                      fontWeight:
                          video.isLiked ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {
                    showCommentsSheet(
                      context: context,
                      title: 'Video Comments',
                      getComments: () => video.comments,
                      onAddComment: (text) =>
                          appState.addVideoComment(video.id, text),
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
                    appState.shareVideo(video.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Video link shared!')),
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
