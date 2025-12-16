import 'package:flutter/material.dart';

class NotificationSettingScreen extends StatefulWidget {
  const NotificationSettingScreen({super.key});

  @override
  State<NotificationSettingScreen> createState() => _NotificationSettingScreenState();
}

class _NotificationSettingScreenState extends State<NotificationSettingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;

  // Notification preferences
  bool _priceAlerts = true;
  bool _transactionAlerts = true;
  bool _newsUpdates = false;
  bool _pushNotifications = true;
  bool _emailNotifications = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..forward();

    _fade = CurvedAnimation(
      parent: _ctrl,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: Column(
            children: [
              _header(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    _sectionTitle("Alert Preferences"),
                    _glassContainer(children: [
                      _toggleItem(
                        icon: Icons.trending_up,
                        title: "Price Alerts",
                        subtitle: "Get notified about price changes",
                        gradient: const LinearGradient(
                          colors: [Color(0xFF43E97B), Color(0xFF38F9D7)],
                        ),
                        value: _priceAlerts,
                        onChanged: (val) => setState(() => _priceAlerts = val),
                      ),
                      _divider(),
                      _toggleItem(
                        icon: Icons.receipt_long,
                        title: "Transaction Alerts",
                        subtitle: "Updates on your transactions",
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6A85F1), Color(0xFF576BE2)],
                        ),
                        value: _transactionAlerts,
                        onChanged: (val) =>
                            setState(() => _transactionAlerts = val),
                      ),
                      _divider(),
                      _toggleItem(
                        icon: Icons.article_outlined,
                        title: "News Updates",
                        subtitle: "Crypto news and announcements",
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFD8BD9), Color(0xFFF5576C)],
                        ),
                        value: _newsUpdates,
                        onChanged: (val) => setState(() => _newsUpdates = val),
                      ),
                      _divider(),
                    ]),
                    const SizedBox(height: 26),
                    _sectionTitle("Notification Channels"),
                    _glassContainer(children: [
                      _toggleItem(
                        icon: Icons.notifications_active,
                        title: "Push Notifications",
                        subtitle: "Receive alerts on this device",
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFA709A), Color(0xFFFEE140)],
                        ),
                        value: _pushNotifications,
                        onChanged: (val) =>
                            setState(() => _pushNotifications = val),
                      ),
                      _divider(),
                      _toggleItem(
                        icon: Icons.email_outlined,
                        title: "Email Notifications",
                        subtitle: "Send alerts to your email",
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0500FF), Color(0xFF667EEA)],
                        ),
                        value: _emailNotifications,
                        onChanged: (val) =>
                            setState(() => _emailNotifications = val),
                      ),
                    ]),
                    const SizedBox(height: 100),
                    _actionButton(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // HEADER
  // ─────────────────────────────────────────────────────────────
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 4),
                    blurRadius: 18,
                    color: Colors.black.withValues(alpha: 0.08),
                  ),
                ],
              ),
              child: Icon(Icons.arrow_back, size: 22, color: Colors.grey[700]),
            ),
          ),
          const SizedBox(width: 16),
          const Text(
            "Notifications",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // SECTION TITLE
  // ─────────────────────────────────────────────────────────────
  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          letterSpacing: .3,
          color: Colors.grey[600],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // GLASS CONTAINER
  // ─────────────────────────────────────────────────────────────
  Widget _glassContainer({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.only(left: 72),
      child: Divider(color: Colors.grey[200], height: 1),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // TOGGLE ITEM
  // ─────────────────────────────────────────────────────────────
  Widget _toggleItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Gradient gradient,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          _iconBadge(icon, gradient),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF0500FF),
            activeTrackColor: const Color(0xFF0500FF).withOpacity(.3),
          ),
        ],
      ),
    );
  }

  Widget _iconBadge(IconData icon, Gradient gradient) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            blurRadius: 16,
            offset: const Offset(0, 6),
            color: Colors.black.withOpacity(.12),
          ),
        ],
      ),
      child: Icon(icon, size: 22, color: Colors.white),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // ACTION BUTTON
  // ─────────────────────────────────────────────────────────────
  Widget _actionButton() {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Notification preferences saved!"),
            backgroundColor: Color(0xFF0500FF),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            colors: [Color(0xFF4FACFE), Color(0xFF00500FF)],
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: 18,
              offset: const Offset(0, 6),
              color: const Color(0xFF00500FF).withOpacity(.30),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, color: Colors.white),
            SizedBox(width: 10),
            Text(
              "Save Preferences",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}