import 'package:flutter/material.dart';
import 'homepage.dart';
import 'notificationpage.dart';
import 'morepage.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  static const Color bgColor = Color(0xFF2B2B2B);
  static const Color cardColor = Color(0xFF3A3A3A);
  static const Color primaryColor = Color(0xFFFFA726);
  static const Color dangerColor = Color(0xFFE57373);
  static const Color successColor = Color(0xFF81C784);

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
          'History',
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _HistoryCard(
            status: 'Reserved',
            statusColor: primaryColor,
            timeAgo: '2 hrs ago',
            showCancel: true,
          ),
          _HistoryCard(
            status: 'Cancelled',
            statusColor: dangerColor,
            timeAgo: '2 Days ago',
          ),
          _HistoryCard(
            status: 'Completed',
            statusColor: successColor,
            timeAgo: '10 Days ago',
          ),
        ],
      ),
      bottomNavigationBar: Container(
        height: 60,
        color: bgColor,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home_outlined, color: Colors.grey),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => HomePage()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: Colors.grey),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const NotificationPage()),
                );
              },
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.history, color: primaryColor),
                SizedBox(height: 4),
                Text(
                  'History',
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 11,
                  ),
                ),
              ],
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
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final String status;
  final Color statusColor;
  final String timeAgo;
  final bool showCancel;

  const _HistoryCard({
    required this.status,
    required this.statusColor,
    required this.timeAgo,
    this.showCancel = false,
  });

  static const Color primaryColor = Color(0xFFFFA726);
  static const Color dangerColor = Color(0xFFE57373);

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
              const Expanded(
                child: Text(
                  'Sea Grill of Merrick Park',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                timeAgo,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Row(
            children: [
              Text(
                status,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              if (showCancel)
                GestureDetector(
                  onTap: () => _showCancelDialog(context),
                  child: const Text(
                    'Cancel Booking',
                    style: TextStyle(
                      color: dangerColor,
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: const [
              Icon(Icons.calendar_today, size: 14, color: primaryColor),
              SizedBox(width: 6),
              Text(
                '17 December 2022 | 12:15 PM',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Row(
            children: const [
              Icon(Icons.people, size: 14, color: primaryColor),
              SizedBox(width: 6),
              Text(
                '2 Guests',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
  void _showCancelDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF3A3A3A),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Are You Sure you want to cancel\nthe booking ?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFEDEDED),
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: dangerColor,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        'Go Back',
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Divider(color: Color(0xFF505050)),
                const SizedBox(height: 6),
                const Text(
                  'Your used points will not be refunded',
                  style: TextStyle(
                    color: Color(0xFFB0B0B0),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Cancellation Policy',
                  style: TextStyle(
                    color: Color(0xFF8A8A8A),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
