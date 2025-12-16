import 'dart:ui';

import 'package:crypto_app/view/card_screen/fund_card_screen.dart';
import 'package:crypto_app/view/notification_screen/notification_screen.dart';
import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Card',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotificationScreen(),
                        ),
                      );
                    },
                    icon: SvgPicture.asset('assets/icons/notification.svg',
                    width: 25,
                    color: const Color(0xFF0500FF)
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),        
              const Text("Link a new Card",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),),
              const SizedBox(height: 20),
              const Text("Get a card linked to crypto account.Pay for purchases, manange funds from one screen",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey
              )),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                height: 200,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration:  BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
                 ),
                 child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF1A5560),
                            Color(0xFF2A4858),
                            Color(0xFF0500FF),
                          ],
                          stops: [0.0, 0.5, 1.0],
                      )
                      )
                    ),
                    Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.white.withValues(alpha:0.15),
                      Colors.white.withValues(alpha:0.05),
                      Colors.transparent,
                    ],
                    stops: [0.0, 0.1, 2.0],
                  ),
                ),
                child: ClipOval(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha:0.08),
                      ),
                      child:  Center(
                  child: Icon(
                    Icons.add,
                    size: 25,
                    color: Colors.white.withValues(alpha:0.7),
                  ),
                ),
              ),
            ),
          ),
        ),
                    ) 
                  ],
                )
              )
            ),
            
            const SizedBox(height: 100),
            CustomButton(
              text: 'Link a new card', 
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FundCardScreen()),
                );
              })
          ],
      ))),
    );
  }
}