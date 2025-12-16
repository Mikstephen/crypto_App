import 'dart:async';

import 'package:crypto_app/view/account_setup_screen/wallet_start_up.dart';
import 'package:flutter/material.dart';

class WalletSetup extends StatefulWidget {
  const WalletSetup({super.key});

  @override
  State<WalletSetup> createState() => _WalletSetupState();
}

class _WalletSetupState extends State<WalletSetup> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WalletStartUp()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  Image.asset("assets/images/walletcreate.png",
                  ),
                  const Text("Creating Wallet...")
                ],
              ),
            ],
          )
        ),),
    );
  }
}