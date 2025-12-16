import 'package:crypto_app/routes/app_routes.dart';
import 'package:crypto_app/view/signin_screen/signin_screen.dart';
import 'package:flutter/material.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;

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
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _header(),
              const SizedBox(height: 22),
              _profileCard(),
              const SizedBox(height: 28),

              /// ACCOUNT
              _sectionTitle("Account Settings"),
              _glassContainer(children: [
                _menuItem(
                  icon: Icons.person_outline,
                  title: "Profile",
                  subtitle: "Manage your personal information",
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6A85F1), Color(0xFF576BE2)],
                  ),
                  onTap: () {
                   Navigator.pushNamed(context, AppRoutes.profile);
                  },
                ),
                _divider(),
                _menuItem(
                  icon: Icons.security,
                  title: "Security",
                  subtitle: "Password and authentication",
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFD8BD9), Color(0xFFF5576C)],
                  ),
                  onTap: () {
                    Navigator.pushNamed(context,AppRoutes.security);
                  },
                ),
                _divider(),
                _menuItem(
                  icon: Icons.notifications_outlined,
                  title: "Notifications",
                  subtitle: "Configure alerts and preferences",
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
                  ),
                  onTap: () {
                    Navigator.pushNamed(context,AppRoutes.notificationSetting);
                  },
                ),
              ]),

              const SizedBox(height: 26),

              /// TRADING
              _sectionTitle("Trading"),
              _glassContainer(children: [
                _menuItem(
                  icon: Icons.history,
                  title: "Transaction History",
                  subtitle: "View all your transactions",
                  gradient: const LinearGradient(
                    colors: [Color(0xFF43E97B), Color(0xFF38F9D7)],
                  ),
                  onTap: () {
                    Navigator.pushNamed(context,AppRoutes.transactionHistory);
                  },
                ),
                _divider(),
                _menuItem(
                  icon: Icons.favorite_outline,
                  title: "Watchlist",
                  subtitle: "Your saved cryptocurrencies",
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFA709A), Color(0xFFFEE140)],
                  ),
                  onTap: () {
                   Navigator.pushNamed(context, AppRoutes.watchlist);
                  },
                ),
                
              ]),

              const SizedBox(height: 26),

              /// SUPPORT
              _sectionTitle("Support & Info"),
              _glassContainer(children: [
                _menuItem(
                  icon: Icons.help_outline,
                  title: "Help Center",
                  subtitle: "FAQs and guides",
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0500FF), Color(0xFFFED6E3)],
                  ),
                  onTap: () {},
                ),
                _divider(),
                _menuItem(
                  icon: Icons.chat_bubble_outline,
                  title: "Contact Support",
                  subtitle: "Get help from our team",
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF9A9E), Color(0xFF0500FF)],
                  ),
                  onTap: () {},
                ),
              ]),

              const SizedBox(height: 32),

              _signOutButton(),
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "More",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
          ),
        ),
        _iconButton(Icons.settings_outlined),
      ],
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 18,
            color: Colors.black.withOpacity(.08),
          ),
        ],
      ),
      child: Icon(icon, size: 22, color: Colors.grey[700]),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // PROFILE CARD
  // ─────────────────────────────────────────────────────────────
  Widget _profileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6B74FF), Color(0xFF0500FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0500FF).withOpacity(.25),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          _profileAvatar(),
          const SizedBox(width: 18),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "John Doe",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "john.doe@email.com",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white70)
        ],
      ),
    );
  }

  Widget _profileAvatar() {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(45),
        color: Colors.white,
      ),
      child: CircleAvatar(
        radius: 35,
        backgroundColor: Colors.grey[200],
        child: const Icon(Icons.person, color: Color(0xFF667EEA), size: 36),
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
  // MENU ITEM
  // ─────────────────────────────────────────────────────────────
  Widget _menuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Gradient gradient,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _iconBadge(icon, gradient),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      )),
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
            Icon(Icons.chevron_right, color: Colors.grey[400])
          ],
        ),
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
  // SIGN OUT BUTTON (ENHANCED)
  // ─────────────────────────────────────────────────────────────
  Widget _signOutButton() {
    const blue = Color(0xFF0500FF);
    const white = Colors.white;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: _showSignOutDialog,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            colors: [
              blue,
              blue,
            ],
          ),
          border: Border.all(color: blue.withOpacity(.25)),
          boxShadow: [
            BoxShadow(
              blurRadius: 18,
              offset: const Offset(0, 6),
              color: blue.withOpacity(.20),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout, color: white),
            SizedBox(width: 10),
            Text(
              "Sign Out",
              style: TextStyle(
                color: white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // DIALOG
  // ─────────────────────────────────────────────────────────────
  void _showSignOutDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Sign Out"),
        content: const Text("Are you sure you want to sign out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel", style: TextStyle(color: Colors.grey[600])),
          ),
          TextButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SigninScreen())),
            child: const Text("Sign Out", style: TextStyle(color: Color(0xFF0500FF))),
          ),
        ],
      ),
    );
  }
}
