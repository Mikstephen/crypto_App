import 'package:crypto_app/providers/security_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class SecurityScreen extends ConsumerStatefulWidget {
  const SecurityScreen({super.key});

  @override
  ConsumerState<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends ConsumerState<SecurityScreen>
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

    // Load settings on init
    // Future.microtask(() => 
    //   ref.read(securitySettingsProvider.notifier).loadSettings()
    // );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(securitySettingsProvider);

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
              
              /// PASSWORD
              _sectionTitle("Password"),
              _glassContainer(children: [
                _menuItem(
                  icon: Icons.lock_outline,
                  title: "Change Password",
                  subtitle: "Update your password",
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFD8BD9), Color(0xFFF5576C)],
                  ),
                  onTap: _showChangePasswordSheet,
                ),
              ]),

              const SizedBox(height: 26),

              /// AUTHENTICATION
              _sectionTitle("Authentication"),
              _glassContainer(children: [
                _toggleItem(
                  icon: Icons.fingerprint,
                  title: "Biometric Login",
                  subtitle: "Use fingerprint or face ID",
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6A85F1), Color(0xFF576BE2)],
                  ),
                  value: settings.biometricEnabled,
                  onChanged: (val) {
                    ref.read(securitySettingsProvider.notifier).toggleBiometric(val);
                  },
                ),
                _divider(),
                _toggleItem(
                  icon: Icons.verified_user_outlined,
                  title: "Two-Factor Authentication",
                  subtitle: "Extra security with 2FA",
                  gradient: const LinearGradient(
                    colors: [Color(0xFF43E97B), Color(0xFF38F9D7)],
                  ),
                  value: settings.twoFactorEnabled,
                  onChanged: (val) {
                    ref.read(securitySettingsProvider.notifier).toggleTwoFactor(val);
                  },
                ),
              ]),
            const SizedBox(height: 26),

              /// PRIVACY
              _sectionTitle("Account"),
              _glassContainer(children: [
                _menuItem(
                  icon: Icons.delete_outline,
                  title: "Delete Account",
                  subtitle: "Permanently remove your account",
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF6B6B), Color(0xFFEE5A6F)],
                  ),
                  onTap: _showDeleteAccountDialog,
                ),
              ]),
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
                  color: Colors.black.withOpacity(.08),
                ),
              ],
            ),
            child: Icon(Icons.arrow_back, size: 22, color: Colors.grey[700]),
          ),
        ),
        const SizedBox(width: 16),
        const Text(
          "Security",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
          ),
        ),
      ],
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

  // ─────────────────────────────────────────────────────────────
  // TOGGLE ITEM
  // ─────────────────────────────────────────────────────────────
  Widget _toggleItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Gradient gradient,
    required bool value,
    required Function(bool) onChanged,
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
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF0500FF),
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
  // DIALOGS
  // ─────────────────────────────────────────────────────────────
  void _showChangePasswordSheet() {
  final currentPasswordCtrl = TextEditingController();
  final newPasswordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  // Define visibility state variables outside the main builder but inside the function
  // These will be managed by the StatefulBuilder's setDialogState.
  bool _isCurrentPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Important for showing keyboard without content overlap
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (dialogContext) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(dialogContext).viewInsets.bottom,
      ),
      child: StatefulBuilder(
        builder: (context, setDialogState) {
          String? passwordError;

          String? validatePassword(String? value) {
            if (value == null || value.isEmpty) return 'Password is required';
            if (value.length < 6) return 'Min 6 characters';
            if (!value.contains(RegExp(r'[A-Z]'))) return 'Must include uppercase';
            if (!value.contains(RegExp(r'[a-z]'))) return 'Must include lowercase';
            if (!value.contains(RegExp(r'[0-9]'))) return 'Must include number';
            if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')))
              return 'Must include special character';
            return null;
          }

          return SingleChildScrollView( // Use SingleChildScrollView to prevent overflow
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const CircleAvatar(
                    backgroundColor: Color(0xFF00500FF),
                    child: Icon(Icons.lock)),
                  // Title
                  const SizedBox(height: 20),
                  const Text(
                    "Change Password",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),

                  // Current Password Field
                  TextField(
                    controller: currentPasswordCtrl,
                    // 1. Control obscureText based on state variable
                    obscureText: !_isCurrentPasswordVisible, 
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xFF00500FF), width: 2.0),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      hintText: "Current Password",
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                      ),
                      // 2. Add the IconButton for toggling visibility
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isCurrentPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          // 3. Toggle the state variable
                          setDialogState(() {
                            _isCurrentPasswordVisible = !_isCurrentPasswordVisible;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // New Password Field
                  TextField(
                    controller: newPasswordCtrl,
                    // 1. Control obscureText based on state variable
                    obscureText: !_isNewPasswordVisible,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xFF00500FF), width: 2.0),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      labelText: "New Password",
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                      ),
                      // 2. Add the IconButton for toggling visibility
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isNewPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          // 3. Toggle the state variable
                          setDialogState(() {
                            _isNewPasswordVisible = !_isNewPasswordVisible;
                          });
                        },
                      ),
                      errorText: passwordError,
                    ),
                    onChanged: (value) {
                      setDialogState(() {
                        passwordError = validatePassword(value);
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Confirm Password Field
                  TextField(
                    controller: confirmPasswordCtrl,
                    // 1. Control obscureText based on state variable
                    obscureText: !_isConfirmPasswordVisible,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xFF00500FF), width: 2.0),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      hintText: "Confirm New Password",
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          // 3. Toggle the state variable
                          setDialogState(() {
                            _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                          });
                        },
                      ),
                      errorText: confirmPasswordCtrl.text.isNotEmpty &&
                              newPasswordCtrl.text != confirmPasswordCtrl.text
                          ? 'Passwords do not match'
                          : null,
                    ),
                    onChanged: (value) {
                      setDialogState(() {});
                    },
                  ),
                  const SizedBox(height: 24),

                  // Actions Row (omitted for brevity, as it was not changed)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: Text("Cancel", style: TextStyle(color: Colors.grey[600])),
                      ),
                      Consumer(
                        builder: (context, ref, child) {
                          final passwordState = ref.watch(passwordChangeProvider);

                          return passwordState.isLoading
                              ? const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                                  child: SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(strokeWidth: 3),
                                  ),
                                )
                              : TextButton(
                                  onPressed: () async {
                                    // Validation and Riverpod logic
                                    if (currentPasswordCtrl.text.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text("Please enter current password")),
                                      );
                                      return;
                                    }

                                    // Changed validation from original to use the new `validatePassword` for consistency
                                    if (validatePassword(newPasswordCtrl.text) != null || newPasswordCtrl.text != confirmPasswordCtrl.text) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text("Please check new password criteria and confirmation")),
                                      );
                                      return;
                                    }

                                    // Call Riverpod provider
                                    await ref.read(passwordChangeProvider.notifier).changePassword(
                                      currentPassword: currentPasswordCtrl.text,
                                      newPassword: newPasswordCtrl.text,
                                    );

                                    if (context.mounted) {
                                      Navigator.pop(dialogContext);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Password changed successfully"),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF00500FF),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text("Change", style: TextStyle(color: Colors.white)),
                                  ),
                          );     
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (_) => Consumer(
        builder: (context, ref, child) {
          final deleteState = ref.watch(accountDeletionProvider);
          
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Text("Delete Account"),
            content: deleteState.isLoading
                ? const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text("Deleting your account..."),
                    ],
                  )
                : const Text(
                    "Are you sure you want to permanently delete your account? This action cannot be undone.",
                  ),
            actions: deleteState.isLoading
                ? []
                : [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Cancel", style: TextStyle(color: Colors.grey[600])),
                    ),
                    TextButton(
                      onPressed: () async {
                        await ref.read(accountDeletionProvider.notifier).deleteAccount();
                        
                        if (context.mounted) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Account deleted successfully"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      child: const Text("Delete", style: TextStyle(color: Colors.red)),
                    ),
                  ],
          );
        },
      ),
    );
  }
}