import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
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
              const Text("Withdraw Funds",
              style: TextStyle(
                fontSize: 20,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
              ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Card Balance",
                            style: TextStyle(
                              color: Colors.white
                            ),
                            ),
                            Text("\$500.00",
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            ),
                          ],
                        ), 
                            const Spacer(),
                             Image.asset("assets/images/mastercard.png",
                            width: 80,
                            )
                          ],
                        ),
                        ],
                ),
              ),
              const SizedBox(height: 20),
             Container(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  decoration: BoxDecoration(
    border: Border.all(color: Colors.grey.shade300),
    borderRadius: BorderRadius.circular(10),
  ),
  child: Row(
    children: [
      // USD Flag and Label
      Container(
        width: 80,
        height: 40,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Row(
          children: [
            Text(
              '🇺🇸',
              style: TextStyle(fontSize: 20),
            ),
            Text(
        'USD',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
          ],
        ),
         
      ),
      const Spacer(),
      // Amount Input
      const Expanded(
        child: TextField(
          textAlign: TextAlign.right,
          keyboardType: TextInputType.number,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: '\$0',
            hintStyle: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    ],
  ),
),      
              const Spacer(),
              CustomButton(
                text: "Withdraw",
                onPressed: () => Navigator.pop(context),
              ),
            ]
          )
        )
      )
    );
  }
}