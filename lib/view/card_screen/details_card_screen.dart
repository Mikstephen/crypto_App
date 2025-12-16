import 'package:flutter/material.dart';

class DetailsCardScreen extends StatefulWidget {
  const DetailsCardScreen({super.key});

  @override
  State<DetailsCardScreen> createState() => _DetailsCardScreenState();
}

class _DetailsCardScreenState extends State<DetailsCardScreen> {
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
                Row(
                  children: [
                    const Text(
                      'Your Virtual Card Details',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Image.asset("assets/images/mastercard.png",
                    width: 80,
                    )
                  ],
                ),
                const SizedBox(height: 20),
                  Container(
                    width: 150,
                    height: 45,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Color(0xFF0500FF).withValues(alpha: 0.2),
                    ),
                    child: const Text(
                      "About this Card",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: Color(0xFF0500FF),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Card Name",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          ),
                          Row(
                            children: [
                              Text("shedrach benson",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              ),
                              Spacer(),
                              Icon(Icons.copy)
                            ],
                          ),
                          SizedBox(height: 10),
                          Text("Card Number",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          ),
                          Row(
                            children: [
                              Text("1234 5678 9012 3456",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              ),
                              Spacer(),
                              Icon(Icons.copy)
                            ],
                          ),
                          SizedBox(height: 10),
                          Text("Expiry Date",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          ),
                          Row(
                            children: [
                              Text("12/24",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              
                              ),
                              Spacer(),
                              Icon(Icons.copy)
                            ],
                          ),
                          SizedBox(height: 10),
                          Text("CVV",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          ),
                          Row(
                            children: [
                              Text("123",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                              ),
                              ),
                              Spacer(),
                              Icon(Icons.copy)
                            ],
                          ),
                          SizedBox(height: 10),
                          Text("Billing Address", 
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),),
                          Row(
                            children: [
                              Text("89 N London Bridge",
                              style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                              ),
                              Spacer(),
                              Icon(Icons.copy)
                            ],
                          ),
                          SizedBox(height: 10),
                          Text("Zip Code",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          ),
                          Row(
                            children: [
                              Text("80909",
                              style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                              ),
                              Spacer(),
                              Icon(Icons.copy)
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                )
            ],
          )
        )),
    );
  }
}