import 'package:flutter/material.dart';
import '../../../../core/models/profile_mode.dart';
import '../../../../core/theme/app_colors.dart';

class ProfileModeToggle extends StatelessWidget {
  final ProfileMode currentMode;
  final ValueChanged<ProfileMode> onChanged;

  const ProfileModeToggle({
    super.key,
    required this.currentMode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isPrivate = currentMode.isPrivate;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
        ),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          _Segment(
            label: 'Private',
            icon: Icons.lock_outline,
            selected: isPrivate,
            color: AppColors.accentPrivate,
            onTap: () => onChanged(ProfileMode.private),
          ),
          _Segment(
            label: 'Professional',
            icon: Icons.work_outline,
            selected: !isPrivate,
            color: AppColors.accentProfessional,
            onTap: () => onChanged(ProfileMode.professional),
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _Segment({
    required this.label,
    required this.icon,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final background = selected ? color.withOpacity(0.15) : Colors.transparent;
    final foreground = selected ? color : Theme.of(context).hintColor;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: foreground),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: foreground,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


