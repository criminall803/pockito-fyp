import 'package:flutter/material.dart';
import '../../../core/models/profile_mode.dart';
import '../../../core/theme/app_colors.dart';
import 'widgets/wallet_balance_card.dart';
import 'widgets/wallet_action_buttons.dart';
import 'widgets/transaction_list_item.dart';

class WalletDashboardPage extends StatelessWidget {
  final ProfileMode profileMode;

  const WalletDashboardPage({
    super.key,
    required this.profileMode,
  });

  @override
  Widget build(BuildContext context) {
    final isPrivate = profileMode.isPrivate;
    final accent =
        isPrivate ? AppColors.accentPrivate : AppColors.accentProfessional;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              'Wallet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    Icon(
                      isPrivate ? Icons.lock_outline : Icons.work_outline,
                      size: 16,
                      color: accent,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      profileMode.label,
                      style:
                          Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: accent,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                WalletBalanceCard(
                  balance: 2450.75,
                  currency: 'PKR',
                  accentColor: accent,
                  profileMode: profileMode,
                ),
                const SizedBox(height: 20),
                WalletActionButtons(
                  accentColor: accent,
                  onScanQr: () {},
                  onSendMoney: () {},
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Transactions',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('View all'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const TransactionListItem(
                  title: 'Coffee with Sara',
                  subtitle: 'Yesterday · Friend',
                  amount: -4.50,
                ),
                const TransactionListItem(
                  title: 'Invoice #2043',
                  subtitle: 'Mon · Client',
                  amount: 320.00,
                ),
                const TransactionListItem(
                  title: 'Groceries',
                  subtitle: 'Sun · Market',
                  amount: -76.90,
                ),
                const TransactionListItem(
                  title: 'Freelance Payout',
                  subtitle: 'Aug 8 · Project X',
                  amount: 780.00,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


