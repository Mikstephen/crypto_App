import 'package:crypto_app/view/dashboard_screen/dashboard_screen.dart';
import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WalletStartUp extends StatefulWidget {
  const WalletStartUp({super.key});

  @override
  State<WalletStartUp> createState() => _WalletStartUpState();
}

class _WalletStartUpState extends State<WalletStartUp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            Center(
              child: RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                  ),
                  children: [
                    TextSpan(text: "Sweet!",
                    style: TextStyle(
                      color: Color(0xFFB01EFF),
                      fontSize: 25,
                      fontWeight: FontWeight.bold
                    ),),
                    TextSpan(text: " Your new\n",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold
                    ),),
                    TextSpan(text: " wallet is ready!",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold)
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Image.asset('assets/images/star.png'),
            Image.asset('assets/images/walletgroup.png'),
            const SizedBox(height: 50),
            const Text("Let's get started.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold
            ),),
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
                    SvgPicture.asset('assets/icons/wallet.svg'),
                    const SizedBox(width: 20),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Buy Crypto",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Buy your first crypto with your card",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: "View Wallet", 
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  (_) => const DashboardScreen()));
                })
          ]
         ),
        ),
      ), 
    );
  }
}