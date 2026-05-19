import 'package:flutter/material.dart';

import '../../feed/screens/feed_screen.dart';

import '../../search/presentation/search_screen.dart';

import '../../chat/presentation/chat_list_screen.dart';

import '../../wallet/presentation/wallet_screen.dart';

import '../../profile/presentation/profile_screen.dart';

import '../../feed/presentation/notifications_screen.dart';

class MainNavigationScreen
    extends StatefulWidget {

  const MainNavigationScreen({
    super.key,
  });

  @override
  State<MainNavigationScreen>
  createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {

  int currentIndex = 0;

  final screens = [

    const FeedScreen(),

    const SearchScreen(),

    const NotificationsScreen(),

    const ChatListScreen(),

    const WalletScreen(),

    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Colors.black,

      body: SafeArea(

        child:
        screens[currentIndex],
      ),

      bottomNavigationBar:
      SizedBox(

        height: 68,

        child: BottomNavigationBar(

          currentIndex:
          currentIndex,

          onTap: (index) {

            setState(() {

              currentIndex =
                  index;
            });
          },

          backgroundColor:
          Colors.black,

          selectedItemColor:
          Colors.white,

          unselectedItemColor:
          Colors.grey,

          type:
          BottomNavigationBarType.fixed,

          selectedFontSize: 12,

          unselectedFontSize: 11,

          items: const [

            BottomNavigationBarItem(

              icon:
              Icon(Icons.home),

              label: 'Home',
            ),

            BottomNavigationBarItem(

              icon:
              Icon(Icons.search),

              label: 'Explore',
            ),

            BottomNavigationBarItem(

              icon:
              Icon(Icons.favorite),

              label: 'Activity',
            ),

            BottomNavigationBarItem(

              icon:
              Icon(Icons.chat),

              label: 'Chats',
            ),

            BottomNavigationBarItem(

              icon: Icon(
                Icons
                    .account_balance_wallet,
              ),

              label: 'Wallet',
            ),

            BottomNavigationBarItem(

              icon:
              Icon(Icons.person),

              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}