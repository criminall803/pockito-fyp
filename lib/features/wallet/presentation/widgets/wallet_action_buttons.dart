import 'package:flutter/material.dart';

class WalletActionButtons extends StatelessWidget {
  final Color accentColor;
  final VoidCallback onScanQr;
  final VoidCallback onSendMoney;

  const WalletActionButtons({
    super.key,
    required this.accentColor,
    required this.onScanQr,
    required this.onSendMoney,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
    );

    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              shape: shape,
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: accentColor.withOpacity(0.12),
              foregroundColor: accentColor,
              elevation: 0,
            ),
            onPressed: onScanQr,
            icon: const Icon(Icons.qr_code_scanner_rounded),
            label: const Text('Scan QR'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              shape: shape,
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: accentColor,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            onPressed: onSendMoney,
            icon: const Icon(Icons.send_rounded),
            label: const Text('Send Money'),
          ),
        ),
      ],
    );
  }
}


