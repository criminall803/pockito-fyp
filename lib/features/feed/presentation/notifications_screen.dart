import 'package:flutter/material.dart';

import '../services/notification_service.dart';

class NotificationsScreen
    extends StatefulWidget {

  const NotificationsScreen({
    super.key,
  });

  @override
  State<NotificationsScreen>
  createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState
    extends State<NotificationsScreen> {

  final NotificationService
  notificationService =
      NotificationService();

  IconData getIcon(
      String type) {

    switch (type) {

      case 'like':
        return Icons.favorite;

      case 'comment':
        return Icons.comment;

      case 'follow':
        return Icons.person_add;

      default:
        return Icons.notifications;
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Colors.black,

      appBar: AppBar(

        backgroundColor:
        Colors.black,

        title:
        const Text(
          'Notifications',
        ),
      ),

      body:
      StreamBuilder<
          List<Map<String,
              dynamic>>>(

        stream:
        notificationService
            .getNotifications(),

        builder:
            (context, snapshot) {

          if (!snapshot
              .hasData) {

            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          final notifications =
              snapshot.data!;

          if (notifications
              .isEmpty) {

            return const Center(

              child: Text(

                'No notifications yet',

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
            notifications.length,

            itemBuilder:
                (context, index) {

              final notification =
              notifications[index];

              return Container(

                margin:
                const EdgeInsets
                    .symmetric(

                  horizontal: 12,

                  vertical: 6,
                ),

                decoration:
                BoxDecoration(

                  color:
                  Colors.grey[900],

                  borderRadius:
                  BorderRadius
                      .circular(
                    15,
                  ),
                ),

                child: ListTile(

                  leading:
                  CircleAvatar(

                    backgroundColor:
                    Colors.blue,

                    child: Icon(

                      getIcon(
                        notification[
                        'type'],
                      ),

                      color:
                      Colors.white,
                    ),
                  ),

                  title: Text(

                    notification[
                    'content'],

                    style:
                    const TextStyle(
                      color:
                      Colors.white,
                    ),
                  ),

                  subtitle: Text(

                    notification[
                    'created_at']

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
                ),
              );
            },
          );
        },
      ),
    );
  }
}