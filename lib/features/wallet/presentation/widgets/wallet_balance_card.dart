import 'package:flutter/material.dart';
import '../../../../core/models/profile_mode.dart';
import '../../../../core/theme/app_colors.dart';

class WalletBalanceCard extends StatelessWidget {
  final double balance;
  final String currency;
  final Color accentColor;
  final ProfileMode profileMode;

  const WalletBalanceCard({
    super.key,
    required this.balance,
    required this.currency,
    required this.accentColor,
    required this.profileMode,
  });

  @override
  Widget build(BuildContext context) {
    final isPrivate = profileMode.isPrivate;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isPrivate
              ? [
                  accentColor,
                  accentColor.withOpacity(0.7),
                ]
              : [
                  AppColors.backgroundDark,
                  accentColor.withOpacity(0.8),
                ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Current Balance',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white70,
                ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$currency ',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white70,
                    ),
              ),
              Text(
                balance.toStringAsFixed(2),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.trending_up_rounded,
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(width: 6),
              Text(
                isPrivate ? '+12.4% vs last week' : '+8.2% vs last month',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Colors.white,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}




