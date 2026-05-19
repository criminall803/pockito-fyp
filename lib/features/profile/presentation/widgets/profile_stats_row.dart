import 'package:flutter/material.dart';
import '../../../../core/models/profile_mode.dart';

class ProfileStatsRow extends StatelessWidget {
  final ProfileMode profileMode;

  const ProfileStatsRow({super.key, required this.profileMode});

  @override
  Widget build(BuildContext context) {
    final isPrivate = profileMode.isPrivate;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StatItem(label: 'Posts', value: '128'),
        _StatItem(
          label: isPrivate ? 'Friends' : 'Followers',
          value: isPrivate ? '320' : '8.4k',
        ),
        _StatItem(
          // For private profiles we show "My Posts" instead of "Close Friends"
          label: isPrivate ? '          ' : 'Following',
          value: isPrivate ? '          ' : '512',
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).hintColor,
              ),
        ),
      ],
    );
  }
}


