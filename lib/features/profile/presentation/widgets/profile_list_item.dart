import 'package:flutter/material.dart';

class ProfileListItem extends StatelessWidget {
  final String name;
  final String subtitle;
  final bool isOnline;

  const ProfileListItem({
    super.key,
    required this.name,
    required this.subtitle,
    required this.isOnline,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        children: [
          CircleAvatar(
            backgroundColor:
                Theme.of(context).colorScheme.primary.withOpacity(0.15),
            child: Text(name[0]),
          ),
          if (isOnline)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.greenAccent.shade400,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    width: 2,
                  ),
                ),
              ),
            ),
        ],
      ),
      title: Text(
        name,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      subtitle: Text(
        subtitle,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).hintColor,
            ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: Theme.of(context).hintColor,
      ),
      onTap: () {
        // TODO: Navigate to profile detail or chat
      },
    );
  }
}


