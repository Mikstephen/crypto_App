import 'package:flutter/material.dart';

class TransactionSuccessScreen extends StatelessWidget {
  final String amount;
  final String crypto;
  final String wallet;

  const TransactionSuccessScreen({
    super.key,
    required this.amount,
    required this.crypto,
    required this.wallet,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Success Circle
            Container(
              height: 110,
              width: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.greenAccent.withValues(alpha: 0.15),
              ),
              child: const Center(
                child: Icon(
                  Icons.check_circle,
                  color: Colors.greenAccent,
                  size: 80,
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Transaction Successful!",
              style: TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "$amount $crypto received",
              style: TextStyle(
                color: Colors.black.withValues(alpha:0.7),
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              "To: $wallet",
              style: TextStyle(
                color: Colors.white.withValues(alpha:0.5),
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 40),

            // Continue Button
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                height: 55,
                width: 180,
                decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Center(
                  child: Text(
                    "Done",
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
