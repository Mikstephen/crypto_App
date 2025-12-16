import 'dart:ui';
import 'package:crypto_app/view/card_screen/add_money_screen.dart';
import 'package:crypto_app/view/card_screen/details_card_screen.dart';
import 'package:crypto_app/view/notification_screen/notification_screen.dart';
import 'package:crypto_app/view/transaction_history/transaction_history_screen.dart';
import 'package:crypto_app/view/card_screen/unlink_card_screen.dart';
import 'package:crypto_app/view/card_screen/withdraw_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class FundCardScreen extends StatefulWidget {
  const FundCardScreen({super.key});

  @override
  State<FundCardScreen> createState() => _FundCardScreenState();
}

class _FundCardScreenState extends State<FundCardScreen> {
  int _selectedIndex = 2;

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => const MoreOptionsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 10),

              /// ─────────────────── HEADER ───────────────────
              Row(
                children: [
                  const Text(
                    'My Card',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const NotificationScreen(),
                        ),
                      );
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/notification.svg',
                      width: 28,
                      color: const Color(0xFF0500FF),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              /// ─────────────────── CARD DISPLAY ───────────────────
              _buildMainCard(),

              const SizedBox(height: 30),

              /// ─────────────────── ACTION BUTTONS ───────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildActionCard(
                    icon: Icons.visibility_rounded,
                    title: 'Details',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DetailsCardScreen(),
                      ),
                    ),
                  ),
                  _buildActionCard(
                    icon: Icons.add_circle_outline,
                    title: 'Add Money',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddMoneyScreen(),
                      ),
                    ),
                  ),
                  _buildActionCard(
                    icon: Icons.link_off_outlined,
                    title: 'Unlink',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const UnlinkCardScreen(),
                      ),
                    ),
                  ),
                  _buildActionCard(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    onTap: () => _showMoreOptions(context),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// ─────────────────── TRANSACTION HEADER ───────────────────
              Row(
                children: [
                  const Text(
                    'Transaction History',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const TransactionHistoryScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'See All',
                      style: TextStyle(
                        color: const Color(0xFF0500FF).withOpacity(0.8),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              /// ─────────────────── TRANSACTION LIST ───────────────────
              _buildTransactionCard(),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),

      /// ─────────────────── BOTTOM NAV ───────────────────
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // --------------------------------------------------------
  //                     MAIN CARD UI
  // --------------------------------------------------------
  Widget _buildMainCard() {
    return Container(
      width: double.infinity,
      height: 210,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.black],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -40,
                right: -40,
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              /// CARD TEXT
              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'E-Card',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'ACTIVE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    const Text(
                      '**** **** **** 1234',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        letterSpacing: 3,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 14),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'BALANCE',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.6),
                                fontSize: 11,
                              ),
                            ),
                            const Text(
                              '\$2,450.00',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const Text(
                          'VISA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------------
  //                     ACTION CARD
  // --------------------------------------------------------
  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF0500FF).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF0500FF), size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------
  //                    TRANSACTION LIST
  // --------------------------------------------------------
  Widget _buildTransactionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          _buildTransactionItem(Icons.currency_bitcoin, 'Bitcoin', '-\$4.50', 'Today'),
          _divider(),
          _buildTransactionItem(Icons.savings_outlined, 'BNB', '-\$29.99', 'Yesterday'),
          _divider(),
          _buildTransactionItem(Icons.local_offer_outlined, 'Discount', '-\$10.00', '2 days ago'),
          _divider(),
          _buildTransactionItem(Icons.add_circle, 'Funds Added', '+\$500.00', 'Yesterday'),
        ],
      ),
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Divider(color: Colors.grey.shade300, height: 1),
    );
  }

  Widget _buildTransactionItem(
    IconData icon,
    String title,
    String amount,
    String date,
  ) {
    return ListTile(
      leading: CircleAvatar(
        radius: 23,
        backgroundColor: Colors.grey.shade200,
        child: Icon(icon, color: Colors.grey.shade700),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
      subtitle: Text(
        date,
        style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
      ),
      trailing: Text(
        amount,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: amount.startsWith('-') ? Colors.red : Colors.green,
        ),
      ),
      
    );
  }

  // --------------------------------------------------------
  //                     BOTTOM NAVIGATION
  // --------------------------------------------------------
  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF0500FF),
      unselectedItemColor: Colors.grey.shade600,
      onTap: (value) {
        if (value != 2) Navigator.pop(context);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: "Swap"),
        BottomNavigationBarItem(icon: Icon(Icons.wallet), label: "Card"),
        BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: "More"),
      ],
    );
  }
}

/// ─────────────────────────────────────────────────────────────
///                    BOTTOM SHEET OPTIONS
/// ─────────────────────────────────────────────────────────────
class MoreOptionsSheet extends StatelessWidget {
  const MoreOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 25),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "More Options",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 6),

          _OptionItem(
            icon: Icons.account_balance_wallet_outlined,
            iconColor: Color(0xFF0500FF),
            title: "Withdraw Funds",
            subtitle: "Move balance from card to your USD wallet",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const WithdrawScreen()),
            ),
          ),
          _OptionItem(
            icon: Icons.description_outlined,
            iconColor: Color(0xFF0500FF),
            title: "Card Statement",
            subtitle: "Get a full statement for your card activity",
            onTap: () => Navigator.pop(context),
          ),
          _OptionItem(
            icon: Icons.pie_chart_outline_outlined,
            iconColor: Color(0xFF0500FF),
            title: "Expense Insights",
            subtitle: "See insights by category and frequency",
            onTap: () => Navigator.pop(context),
          ),
          _OptionItem(
            icon: Icons.delete_forever_outlined,
            iconColor: Colors.red,
            title: "Delete Virtual Card",
            subtitle: "Permanently terminate this card",
            onTap: () => Navigator.pop(context),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class _OptionItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _OptionItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 28,
        backgroundColor: Colors.grey.shade200,
        child: Icon(icon, color: iconColor, size: 26),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
    );
  }
}
