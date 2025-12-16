import 'package:crypto_app/view/dashboard_screen/dashboard_screen.dart';
import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crypto_app/providers/update_password_provider.dart';


class UpdatePasswordScreen extends ConsumerStatefulWidget {
  const UpdatePasswordScreen({super.key});

  @override
  ConsumerState<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends ConsumerState<UpdatePasswordScreen> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

   @override
  void initState() {
    super.initState();
    _newPasswordController.addListener(() => ref.read(updatePasswordProvider.notifier).updateNewPassword(_newPasswordController.text));
    _confirmPasswordController.addListener(() => ref.read(updatePasswordProvider.notifier).updateConfirmPassword(_confirmPasswordController.text));
  }
  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleVerify() async {
    await ref.read(updatePasswordProvider.notifier).verifyPasswords();
    if (!mounted) return;
    final state = ref.read(updatePasswordProvider);


    if (state.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.errorMessage!),
          backgroundColor: Colors.red,
        ),
      );
    } else if (state.isSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password updated successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      // Clear the provider state before navigating
      ref.read(updatePasswordProvider.notifier).reset();

      // Navigate to dashboard screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
      );
    }
  }
  
 
  

  @override
  Widget build(BuildContext context) {
    final updateState = ref.watch(updatePasswordProvider);
    final updateNotifier = ref.read(updatePasswordProvider.notifier);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back_ios_new),
              ),
              const SizedBox(height: 20),
              const Text(
                "Update Your Password",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Enter a new password that you haven’t used before, and also confirm it.",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 40),
              const Text( 
                "New Password",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _newPasswordController,
                obscureText: !updateState.isPasswordVisible, 
                onChanged: (value) => updateNotifier.clearPasswordError(), // false = visible, true = hidden,
                decoration: InputDecoration(
                  hintText: "New Password",
                  suffixIcon: IconButton(
                    icon: Icon(updateState.isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => updateNotifier.togglePasswordVisibility(),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Colors.grey,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text( 
                "Confirm Password",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _confirmPasswordController,
                obscureText: !updateState.isPasswordVisible,
                onChanged: (value) => updateNotifier.clearPasswordError(), 
                decoration: InputDecoration(
                  hintText: "Confirm Password",
                  suffixIcon: IconButton(
                    icon: Icon(updateState.isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => updateNotifier.togglePasswordVisibility()
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Colors.grey,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
              const Spacer(),
              CustomButton(
                text: updateState.isVerifying ? "Verifying..." : "Verify",
                onPressed: updateState.isVerifying ? null : _handleVerify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}