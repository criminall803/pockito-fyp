import 'package:supabase_flutter/supabase_flutter.dart';

class WalletService {

  final supabase =
      Supabase.instance.client;

  // WALLET BALANCE
  Stream<double> getBalance() {

    final user =
        supabase.auth.currentUser;

    return supabase

        .from('wallets')

        .stream(
          primaryKey: ['id'],
        )

        .eq(
          'user_id',
          user!.id,
        )

        .map((data) {

      if (data.isEmpty) {

        return 0.0;
      }

      return double.parse(

        data.first['balance']
            .toString(),
      );
    });
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    final user = supabase.auth.currentUser;

    final response = await supabase
        .from('profiles')
        .select()
        .neq(
          'id',
          user!.id,
        );

    return List<Map<String, dynamic>>.from(response);
  }

  Stream<List<Map<String, dynamic>>> getTransactions() {
    final user = supabase.auth.currentUser;

    return supabase
        .from('transactions')
        .stream(
          primaryKey: ['id'],
        )
        .order(
          'created_at',
          ascending: false,
        )
        .map((transactions) {
      return transactions
          .where((tx) {
            return tx['sender_id'] == user!.id ||
                tx['receiver_id'] == user.id;
          })
          .map<Map<String, dynamic>>(
              (tx) => Map<String, dynamic>.from(tx))
          .toList();
    });
  }

  // SEND MONEY
  Future<void> sendMoney({

    required String receiverId,

    required double amount,

  }) async {

    final sender =
        supabase.auth.currentUser;

    // GET SENDER WALLET
    final senderWallet =
    await supabase

        .from('wallets')

        .select()

        .eq(
          'user_id',
          sender!.id,
        )

        .maybeSingle();

    if (senderWallet == null) {

      throw Exception(
        'Sender wallet not found',
      );
    }

    // GET RECEIVER WALLET
    final receiverWallet =
    await supabase

        .from('wallets')

        .select()

        .eq(
          'user_id',
          receiverId,
        )

        .maybeSingle();

    if (receiverWallet == null) {

      throw Exception(
        'Receiver wallet not found',
      );
    }

    final senderBalance =
    double.parse(

      senderWallet['balance']
          .toString(),
    );

    final receiverBalance =
    double.parse(

      receiverWallet['balance']
          .toString(),
    );

    if (senderBalance < amount) {

      throw Exception(
        'Insufficient balance',
      );
    }

    // UPDATE SENDER
    await supabase

        .from('wallets')

        .update({

      'balance':
      senderBalance - amount,

    })

        .eq(
      'id',
      senderWallet['id'],
    );

    // UPDATE RECEIVER
    await supabase

        .from('wallets')

        .update({

      'balance':
      receiverBalance + amount,

    })

        .eq(
      'id',
      receiverWallet['id'],
    );
  }
}