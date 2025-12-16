import 'package:crypto_app/view/account_setup_screen/setup_faceid_screen.dart';
import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController _pinController = TextEditingController();
  String _enteredPin = '';
  bool _isVerifying = false; // Track if verification is in progress

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _handleVerify() {
    if (_enteredPin.length == 6) {
      setState(() {
        _isVerifying = true; // Disable button after click
      });
      
      // Navigate to dashboard
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SetupFaceidScreen()),
      );
    } else {
      // Show error message if PIN is incomplete
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the complete 6-digit code'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
                "Verify Your Email",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Enter the verification code sent to your email address",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 40),
              Pinput(
                length: 6,
                controller: _pinController,
                onChanged: (pin) {
                  setState(() {
                    _enteredPin = pin;
                  });
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Text(
                    "Didn't receive the code? ",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Resend code logic here
                    },
                    child: const Text(
                      "Resend Code",
                      style: TextStyle(
                        color: Color(0xFF0500FF),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Show button only when 6 digits are entered and not verifying
              if (_enteredPin.length == 6 && !_isVerifying)
                CustomButton(
                  text: "Verify",
                  onPressed: _handleVerify,
                )
              else if (_isVerifying)
                // Show disabled button after verification
                Opacity(
                  opacity: 0.5,
                  child: CustomButton(
                    text: "Verifying...",
                    onPressed: () {}, // No action when disabled
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}