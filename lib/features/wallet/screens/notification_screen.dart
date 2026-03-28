import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

/// Displays recent push notifications and transaction alerts.
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock notifications for UI testing
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Money Received!',
        'body': 'You have received ₹2000 from Alex.',
        'time': '2 mins ago',
        'icon': FontAwesome.arrow_down_solid,
        'color': Colors.green,
      },
      {
        'title': 'Payment Successful',
        'body': 'Paid ₹450 to Starbucks Coffee.',
        'time': '2 hours ago',
        'icon': FontAwesome.check_solid,
        'color': Colors.blue,
      },
      {
        'title': 'Security Alert',
        'body': 'New login from an unrecognized device.',
        'time': '1 day ago',
        'icon': FontAwesome.shield_halved_solid,
        'color': Colors.orange,
      },
      {
        'title': 'Wallet Top-up',
        'body': 'Successfully added ₹5000 to your wallet.',
        'time': '2 days ago',
        'icon': FontAwesome.wallet_solid,
        'color': Colors.purple,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12.0),
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: notif['color'].withOpacity(0.1),
                  child: Icon(
                    notif['icon'],
                    color: notif['color'],
                    size: 16,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              notif['title'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Text(
                            notif['time'],
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notif['body'],
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
