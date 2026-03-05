import 'package:flutter/material.dart';
import 'historypage.dart';
import 'morepage.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  static const Color bgColor = Color(0xFF2B2B2B);
  static const Color cardColor = Color(0xFF3A3A3A);
  static const Color primaryColor = Color(0xFFFFA726);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Color(0xFFEDEDED),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                _NotificationCard(
                  title: 'Sea Grill of Merrick Park',
                  timeAgo: '2 hrs ago',
                  message: 'Your Table is Booked',
                  date: '17 December 2022 | 12:15 PM',
                  guests: '2 Guests',
                  showDetails: true,
                ),
                _NotificationCard(
                  title: 'Sea Grill of Merrick Park',
                  timeAgo: '10 hrs ago',
                  message: 'Your Table is Booked',
                  date: '17 December 2022 | 12:15 PM',
                  guests: '2 Guests',
                  showDetails: true,
                ),
                _NotificationCard(
                  title: 'Sea Grill of Merrick Park',
                  timeAgo: '3 Days ago',
                  message: 'Thank you for visiting. Please come again',
                ),
                _NotificationCard(
                  title: 'Sea Grill of Merrick Park',
                  timeAgo: '3 Days ago',
                  message: 'Your booking has been canceled',
                ),
                _NotificationCard(
                  title: 'Sea Grill of Merrick Park',
                  timeAgo: '10 hrs ago',
                  message: 'Your Table is Booked',
                  date: '17 December 2022 | 12:15 PM',
                  guests: '2 Guests',
                  showDetails: true,
                ),
              ],
            ),
          ),
          _bottomNav(context),
        ],
      ),
    );
  }
  Widget _bottomNav(BuildContext context) {
    return Container(
      height: 60,
      color: cardColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(Icons.home, color: Colors.grey),
          ),
          const Icon(Icons.notifications, color: primaryColor),
                      GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HistoryPage(),
                  ),
                );
              },
              child: const Icon(Icons.history, color: Colors.grey),
            ),
          IconButton(
  icon: const Icon(Icons.more_horiz, color: Colors.grey),
  onPressed: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MorePage()),
    );
  },
),

        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final String title;
  final String timeAgo;
  final String message;
  final String? date;
  final String? guests;
  final bool showDetails;

  const _NotificationCard({
    required this.title,
    required this.timeAgo,
    required this.message,
    this.date,
    this.guests,
    this.showDetails = false,
  });

  static const Color primaryColor = Color(0xFFFFA726);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF3A3A3A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFFEDEDED),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                timeAgo,
                style: const TextStyle(
                  color: Color(0xFFB0B0B0),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            message,
            style: const TextStyle(
              color: Color(0xFFCCCCCC),
              fontSize: 13,
            ),
          ),
          if (showDetails) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: 14,
                  color: primaryColor,
                ),
                const SizedBox(width: 6),
                Text(
                  date ?? '',
                  style: const TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(
                  Icons.people,
                  size: 14,
                  color: primaryColor,
                ),
                const SizedBox(width: 6),
                Text(
                  guests ?? '',
                  style: const TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
