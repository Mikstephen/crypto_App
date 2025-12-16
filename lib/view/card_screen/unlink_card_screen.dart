import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class UnlinkCardScreen extends StatefulWidget {
  const UnlinkCardScreen({super.key});

  @override
  State<UnlinkCardScreen> createState() => _UnlinkCardScreenState();
}

class _UnlinkCardScreenState extends State<UnlinkCardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios_new)),
                const SizedBox(height: 15),
                CircleAvatar(
                  backgroundColor: Colors.blue.shade50,
                  radius: 25,
                  child: Icon(Icons.settings, color: Color(0xFF0500FF), size: 25),
                ),
                const SizedBox(height: 30),
                const Text("Unlink Card",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                ),),
                const SizedBox(height: 20),
                const Text("Are you sure you want to unlink this card? You'll not be able to make payment while this card is unlinked.",
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                ),),
                const Spacer(),
                CustomButton(
                  text: "Yes, Unlink Card", 
                  onPressed: (){}),
                  const SizedBox(height: 20),
                  CustomButton(
                    color: Colors.white,
                    colorText: const Color(0xFF0500FF),
                    text: "No, Cancel", 
                    onPressed: (){}),
            ],
          ),
        ),),
    );
  }
}