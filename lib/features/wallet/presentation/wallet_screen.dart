import 'package:flutter/material.dart';

import '../services/wallet_service.dart';

class WalletScreen
    extends StatefulWidget {

  const WalletScreen({
    super.key,
  });

  @override
  State<WalletScreen>
  createState() =>
      _WalletScreenState();
}

class _WalletScreenState
    extends State<WalletScreen> {

  final WalletService
  walletService =
      WalletService();

  List<Map<String, dynamic>>
  users = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadUsers();
  }

  Future<void> loadUsers()
  async {

    final fetchedUsers =
    await walletService
        .getUsers();

    setState(() {

      users = fetchedUsers;

      isLoading = false;
    });
  }

  Future<void> sendMoney(
      String receiverId)
  async {

    final amountController =
        TextEditingController();

    await showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor:
          Colors.black,

          shape:
          RoundedRectangleBorder(

            borderRadius:
            BorderRadius.circular(
              20,
            ),
          ),

          title: const Text(

            'Send Money',

            style:
            TextStyle(
              color:
              Colors.white,
            ),
          ),

          content: TextField(

            controller:
            amountController,

            keyboardType:
            TextInputType.number,

            style:
            const TextStyle(
              color:
              Colors.white,
            ),

            decoration:
            InputDecoration(

              hintText:
              'Enter amount',

              hintStyle:
              const TextStyle(
                color:
                Colors.grey,
              ),

              filled: true,

              fillColor:
              Colors.grey[900],

              border:
              OutlineInputBorder(

                borderRadius:
                BorderRadius.circular(
                  15,
                ),

                borderSide:
                BorderSide.none,
              ),
            ),
          ),

          actions: [

            ElevatedButton(

              onPressed: () async {

                try {

                  await walletService
                      .sendMoney(

                    receiverId:
                    receiverId,

                    amount:
                    double.parse(

                      amountController
                          .text,
                    ),
                  );

                  if (!mounted) {
                    return;
                  }

                  Navigator.pop(
                      context);

                } catch (e) {

                  ScaffoldMessenger
                      .of(context)

                      .showSnackBar(

                    SnackBar(

                      content:
                      Text(
                        e.toString(),
                      ),
                    ),
                  );
                }
              },

              child: const Text(
                'Send',
              ),
            ),
          ],
        );
      },
    );
  }

  Widget buildQuickSend(
      Map<String, dynamic> user) {

    return GestureDetector(

      onTap: () {

        sendMoney(
          user['id'],
        );
      },

      child: Container(

        width: 90,

        margin:
        const EdgeInsets.only(
          right: 15,
        ),

        child: Column(

          children: [

            CircleAvatar(

              radius: 32,

              backgroundImage:

              user['avatar_url']
              != ''

                  ? NetworkImage(
                user[
                'avatar_url'],
              )

                  : null,

              child:
              user['avatar_url']
              == ''

                  ? const Icon(
                Icons.person,
              )

                  : null,
            ),

            const SizedBox(
              height: 8,
            ),

            Text(

              user['username'],

              style:
              const TextStyle(

                color:
                Colors.white,

                fontSize: 12,
              ),

              overflow:
              TextOverflow
                  .ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Colors.black,

      appBar: AppBar(

        backgroundColor:
        Colors.black,

        elevation: 0,

        title: const Text(

          'Wallet',

          style: TextStyle(

            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      body:

      isLoading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : Column(

        children: [

          // BALANCE CARD
          StreamBuilder<double>(

            stream:
            walletService
                .getBalance(),

            builder:
                (context, snapshot) {

              final balance =
                  snapshot.data ??
                      0;

              return Container(

                width:
                double.infinity,

                margin:
                const EdgeInsets
                    .all(16),

                padding:
                const EdgeInsets
                    .all(24),

                decoration:
                BoxDecoration(

                  gradient:
                  const LinearGradient(

                    colors: [

                      Color(
                        0xff4facfe,
                      ),

                      Color(
                        0xff00f2fe,
                      ),
                    ],
                  ),

                  borderRadius:
                  BorderRadius
                      .circular(
                    25,
                  ),
                ),

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

                  children: [

                    const Text(

                      'Current Balance',

                      style:
                      TextStyle(

                        color:
                        Colors.white70,

                        fontSize:
                        16,
                      ),
                    ),

                    const SizedBox(
                      height: 12,
                    ),

                    Text(

                      '\$${balance.toStringAsFixed(2)}',

                      style:
                      const TextStyle(

                        color:
                        Colors.white,

                        fontSize:
                        38,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Row(

                      children: const [

                        Icon(

                          Icons.security,

                          color:
                          Colors.white,
                        ),

                        SizedBox(
                          width: 8,
                        ),

                        Text(

                          'Secure Payments',

                          style:
                          TextStyle(
                            color:
                            Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),

          // QUICK SEND
          const Padding(

            padding:
            EdgeInsets.symmetric(
              horizontal: 16,
            ),

            child: Align(

              alignment:
              Alignment.centerLeft,

              child: Text(

                'Quick Send',

                style: TextStyle(

                  color:
                  Colors.white,

                  fontSize: 20,

                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 15,
          ),

          SizedBox(

            height: 110,

            child: ListView.builder(

              scrollDirection:
              Axis.horizontal,

              padding:
              const EdgeInsets
                  .symmetric(
                horizontal: 16,
              ),

              itemCount:
              users.length,

              itemBuilder:
                  (context, index) {

                return buildQuickSend(
                  users[index],
                );
              },
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          // TRANSACTIONS
          const Padding(

            padding:
            EdgeInsets.symmetric(
              horizontal: 16,
            ),

            child: Align(

              alignment:
              Alignment.centerLeft,

              child: Text(

                'Recent Transactions',

                style: TextStyle(

                  color:
                  Colors.white,

                  fontSize: 20,

                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Expanded(

            child:
            StreamBuilder<
                List<Map<String,
                    dynamic>>>(

              stream:
              walletService
                  .getTransactions(),

              builder:
                  (context, snapshot) {

                if (!snapshot
                    .hasData) {

                  return const Center(
                    child:
                    CircularProgressIndicator(),
                  );
                }

                final transactions =
                    snapshot.data!;

                if (transactions
                    .isEmpty) {

                  return const Center(

                    child: Text(

                      'No transactions yet',

                      style:
                      TextStyle(
                        color:
                        Colors.white,
                      ),
                    ),
                  );
                }

                return ListView.builder(

                  itemCount:
                  transactions.length,

                  itemBuilder:
                      (context,
                      index) {

                    final tx =
                    transactions[index];

                    return Container(

                      margin:
                      const EdgeInsets
                          .symmetric(

                        horizontal: 14,

                        vertical: 6,
                      ),

                      decoration:
                      BoxDecoration(

                        color:
                        Colors.grey[900],

                        borderRadius:
                        BorderRadius
                            .circular(
                          18,
                        ),
                      ),

                      child: ListTile(

                        leading:
                        CircleAvatar(

                          backgroundColor:
                          Colors.green,

                          child: const Icon(

                            Icons
                                .swap_horiz,

                            color:
                            Colors.white,
                          ),
                        ),

                        title: Text(

                          '\$${tx['amount']}',

                          style:
                          const TextStyle(

                            color:
                            Colors.white,

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        subtitle: Text(

                          tx['created_at']

                              .toString()

                              .substring(
                            0,
                            16,
                          ),

                          style:
                          const TextStyle(
                            color:
                            Colors.grey,
                          ),
                        ),

                        trailing:
                        const Icon(

                          Icons.arrow_forward_ios,

                          color:
                          Colors.grey,

                          size: 16,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}