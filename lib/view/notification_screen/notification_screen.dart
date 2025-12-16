import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool isLoading = true;
  String? errorMessage;
  List<NotificationItem> notifications = [];

  @override
  void initState() {
    super.initState();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      await Future.delayed(const Duration(seconds: 2));

      final apiData = [
        NotificationItem(
          title: 'Bitcoin Alert',
          message: 'BTC has increased by 5.2% in the last hour',
          time: '2 min ago',
          type: NotificationType.priceAlert,
          isRead: false,
        ),
        NotificationItem(
          title: 'Portfolio Update',
          message: 'Your portfolio value has reached a new high',
          time: '1 hour ago',
          type: NotificationType.portfolio,
          isRead: false,
        ),
        NotificationItem(
          title: 'Market News',
          message: 'Ethereum 2.0 staking rewards now available',
          time: '3 hours ago',
          type: NotificationType.news,
          isRead: false,
        ),
      ];

      setState(() {
        notifications = apiData;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load notifications: $e";
        isLoading = false;
      });
    }
  }

  void _markAsRead(int index) {
    setState(() {
      notifications[index].isRead = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4ED),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F4ED),
        elevation: 0,
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF0500FF)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (!isLoading && notifications.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.refresh, color: Color(0xFF0500FF)),
              onPressed: fetchNotifications,
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(Color(0xFF0500FF)),
            ),
            const SizedBox(height: 16),
            Text(
              "Loading notifications...",
              style: TextStyle(
                color: Colors.black.withOpacity(0.6),
                fontSize: 14,
              ),
            )
          ],
        ),
      );
    }

    if (errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red.withOpacity(0.6)),
              const SizedBox(height: 16),
              const Text(
                "Oops! Something went wrong",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black.withOpacity(0.6), fontSize: 14),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: fetchNotifications,
                icon: const Icon(Icons.refresh),
                label: const Text("Try Again"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0500FF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              )
            ],
          ),
        ),
      );
    }

    if (notifications.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF0500FF).withOpacity(0.1),
                    const Color(0xFF0500FF).withOpacity(0.05),
                  ],
                ),
              ),
              child: Icon(Icons.notifications_none,
                  size: 64, color: const Color(0xFF0500FF).withOpacity(0.6)),
            ),
            const SizedBox(height: 24),
            const Text(
              "No notifications yet",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              "When you get notifications, they’ll show up here",
              style: TextStyle(color: Colors.black.withOpacity(0.6)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextButton.icon(
              onPressed: fetchNotifications,
              icon: const Icon(Icons.refresh),
              label: const Text("Refresh"),
              style: TextButton.styleFrom(foregroundColor: const Color(0xFF0500FF)),
            )
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: fetchNotifications,
      color: const Color(0xFF0500FF),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return AnimatedContainer(
            duration: Duration(milliseconds: 300 + index * 100),
            curve: Curves.easeOutBack,
            child: NotificationCard(
              notification: notifications[index],
              onTap: () => _markAsRead(index),
            ),
          );
        },
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final NotificationItem notification;
  final VoidCallback onTap;

  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: notification.isRead
                    ? [const Color(0xFFE5E0D1), const Color(0xFFE9DFD2)]
                    : [const Color(0xFFE1D5C5), const Color(0xFFE5DCCD)],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: notification.isRead
                    ? Colors.transparent
                    : const Color(0xFFD5C0A0).withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: _getTypeColors(notification.type),
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getTypeIcon(notification.type),
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              notification.title,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: notification.isRead
                                    ? FontWeight.w500
                                    : FontWeight.w600,
                              ),
                            ),
                          ),
                          if (!notification.isRead)
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Color(0xFF0500FF),
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notification.message,
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.7),
                          fontSize: 12,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        notification.time,
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.5),
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Color> _getTypeColors(NotificationType type) {
    switch (type) {
      case NotificationType.priceAlert:
        return [const Color(0xFF00D4FF), const Color(0xFF0099CC)];
      case NotificationType.portfolio:
        return [const Color(0xFF00FF88), const Color(0xFF00CC6A)];
      case NotificationType.news:
        return [const Color(0xFFFF6B35), const Color(0xFFCC5429)];
      case NotificationType.security:
        return [const Color(0xFFFF3B30), const Color(0xFFCC2F26)];
    }
  }

  IconData _getTypeIcon(NotificationType type) {
    switch (type) {
      case NotificationType.priceAlert:
        return Icons.trending_up;
      case NotificationType.portfolio:
        return Icons.account_balance_wallet;
      case NotificationType.news:
        return Icons.article;
      case NotificationType.security:
        return Icons.security;
    }
  }
}

class NotificationItem {
  final String title;
  final String message;
  final String time;
  final NotificationType type;
  bool isRead;

  NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.isRead,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      title: json['title'],
      message: json['message'],
      time: json['time'],
      type: NotificationType.values.firstWhere(
        (e) => e.toString() == "NotificationType.${json['type']}",
        orElse: () => NotificationType.news,
      ),
      isRead: json['isRead'] ?? false,
    );
  }
}

enum NotificationType { priceAlert, portfolio, news, security }
