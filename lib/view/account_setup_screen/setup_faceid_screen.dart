import 'package:crypto_app/view/account_setup_screen/secret_phrase_screen.dart';
import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:local_auth/local_auth.dart';

class SetupFaceidScreen extends StatefulWidget {
  const SetupFaceidScreen({super.key});

  @override
  State<SetupFaceidScreen> createState() => _SetupFaceidScreenState();
}

class _SetupFaceidScreenState extends State<SetupFaceidScreen> {
  int currentIndex = 0;
  bool isFaceIdEnabled = false;
  bool isBiometricSupported = false;
  final LocalAuthentication localAuth = LocalAuthentication();

  @override
  void initState() {
    super.initState();
    _checkBiometricSupport();
  }

  Future<void> _checkBiometricSupport() async {
    final bool isAvailable = await localAuth.isDeviceSupported();
    final bool canCheckBiometrics = await localAuth.canCheckBiometrics;
    setState(() => isBiometricSupported = isAvailable && canCheckBiometrics);
  }

  Future<void> _authenticateWithBiometrics() async {
    if (!isBiometricSupported) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Biometric authentication not available')),
      );
      return;
    }

    try {
      final bool didAuthenticate = await localAuth.authenticate(
        localizedReason: 'Please authenticate to enable Face ID for your wallet',
        options: const AuthenticationOptions(
          biometricOnly: true,
        ),
      );
      if (didAuthenticate) {
        setState(() => isFaceIdEnabled = true);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Authentication failed: ${e.toString()}')),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),
              Image.asset('assets/images/faceid.png'),
              const SizedBox(height: 30),
              const Text(
                "Protect your wallet",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Adding biometric security will ensure that you are the only one that can access your wallet",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(10),
                width: 400,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset('assets/icons/faceid.svg'),
                    const SizedBox(width: 20),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Face ID",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Use Face ID Authentication",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: isFaceIdEnabled,
                      onChanged: isBiometricSupported ? (value) {
                        if (value) {
                          _authenticateWithBiometrics();
                        } else {
                          setState(() => isFaceIdEnabled = false);
                        }
                      } : null,
                      activeColor: Colors.blue,
                      activeTrackColor: Colors.blue.shade200,
                      inactiveThumbColor: Colors.grey,
                      inactiveTrackColor: Colors.grey.shade300,
                    )
                  ],
                ),
              ),
              const Spacer(),
              CustomButton(text: "Next", 
              onPressed: (){
                 Navigator.push(context, MaterialPageRoute(builder:  (_) => const SecretPhraseScreen()));
              })
            ],
          ),
        )),
    );
  }
}