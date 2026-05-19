import 'package:flutter/material.dart';
import '../../../core/models/profile_mode.dart';

class FeedPage extends StatelessWidget {
  final ProfileMode profileMode;

  const FeedPage({super.key, required this.profileMode});

  @override
  Widget build(BuildContext context) {
    final isPrivate = profileMode.isPrivate;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            isPrivate ? 'Private Feed' : 'Pro Feed',
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add_box_outlined),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  builder: (_) => const _CreatePostSheet(),
                );
              },
            ),
          ],
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 21,
          itemBuilder: (context, index) {
            if (index == 0) {
              // Stories strip (fixed layout to avoid overflow)
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Stories',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        TextButton.icon(
                          onPressed: () {
                            // Post story action
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Post Story')),
                            );
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Post Story'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemBuilder: (context, sIndex) {
                        final imgId = 100 + sIndex;
                        final url = 'https://picsum.photos/id/$imgId/200/200';
                        return Column(
                          children: [
                            CircleAvatar(
                              radius: 32,
                              backgroundImage: NetworkImage(url),
                              backgroundColor: Colors.grey.shade200,
                            ),
                            const SizedBox(height: 6),
                            SizedBox(
                              width: 72,
                              child: Text(
                                'User ${sIndex + 1}',
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemCount: 8,
                    ),
                  ),
                ],
              );
            }

            final feedIndex = index - 1;
            return _FeedCard(
              isPrivate: isPrivate,
              index: feedIndex,
            );
          },
        ),
      ),
    );
  }
}

class _FeedCard extends StatefulWidget {
  final bool isPrivate;
  final int index;

  const _FeedCard({
    required this.isPrivate,
    required this.index,
  });

  @override
  State<_FeedCard> createState() => _FeedCardState();
}

class _FeedCardState extends State<_FeedCard> {
  bool _liked = false;
  int _likes = 12;

  @override
  Widget build(BuildContext context) {
    final isPrivate = widget.isPrivate;
    final index = widget.index;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              child: Text(isPrivate ? 'F' : 'P'),
            ),
            title: Text(
              isPrivate ? 'Friend ${index + 1}' : 'Pro Account ${index + 1}',
            ),
            subtitle: Text(
              isPrivate ? 'Close friend' : 'Product Designer',
            ),
            trailing: const Icon(Icons.more_horiz),
          ),
          GestureDetector(
            onTap: () {
              final imgId = 200 + (index % 50);
              final url = 'https://picsum.photos/id/$imgId/800/800';
              showDialog(
                context: context,
                builder: (_) => Dialog(
                  insetPadding: const EdgeInsets.all(12),
                  child: InteractiveViewer(
                    child: Image.network(
                      url,
                      fit: BoxFit.contain,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const SizedBox(
                          height: 220,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      },
                      errorBuilder: (context, error, stack) => const SizedBox(
                        height: 220,
                        child: Center(child: Icon(Icons.broken_image)),
                      ),
                    ),
                  ),
                ),
              );
            },
            child: Container(
              height: 320,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.grey.shade200,
              ),
              clipBehavior: Clip.hardEdge,
              child: Image.network(
                'https://picsum.photos/id/${200 + (index % 50)}/800/600',
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stack) => const Center(
                  child: Icon(Icons.broken_image),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              isPrivate
                  ? 'Hanging out with friends at the park 🌿'
                  : 'Designing a clean wallet dashboard for a new super app.',
            ),
          ),

          // Actions: like, comment, share
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _liked = !_liked;
                      _likes += _liked ? 1 : -1;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(_liked ? 'Liked' : 'Unliked')),
                    );
                  },
                  icon: Icon(_liked ? Icons.favorite : Icons.favorite_border, color: _liked ? Colors.red : null),
                ),
                Text('$_likes'),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Comment')));
                  },
                  icon: const Icon(Icons.mode_comment_outlined),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Share')));
                  },
                  icon: const Icon(Icons.share_outlined),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CreatePostSheet extends StatelessWidget {
  const _CreatePostSheet();

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: bottomInset + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 42,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Text(
            'Create Post',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          TextField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'What\'s on your mind?',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.image_outlined),
            label: const Text('Add image'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('Post'),
            ),
          ),
        ],
      ),
    );
  }
}


