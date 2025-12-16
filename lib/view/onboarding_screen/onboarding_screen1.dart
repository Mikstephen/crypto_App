import 'package:crypto_app/utils/system_ui_helper.dart';
import 'package:crypto_app/view/onboarding_screen/model.dart';
import 'package:crypto_app/view/signup_screen/signup_screen.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<OnboardingPageModel> pages = [
    OnboardingPageModel(
      image: "assets/images/onboarding1.png",
      title: "Your all access\npass to Web3",
      subtitle: "A wallet built to be your ultimate gate to Crypto",
    ),
    OnboardingPageModel(
      image: "assets/images/onboarding2.png",
      title: "Non-custodial\n& secure",
      subtitle: "Rest knowing you have complete control over your digital assets, keys, and data",
    ),
    OnboardingPageModel(
      image: "assets/images/onboarding3.png",
      title: "Invest Smarter\nwith AI",
      subtitle: "Our AI helps you make informed smart decisions regarding your assets",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    SystemUIHelper.setTransparentStatusBar();
    return Scaffold(
      backgroundColor: Color(0xFFEFF6FF),
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: PageView.builder(
        controller: _controller,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        itemCount: pages.length,
        itemBuilder: (context, index) {
          final page = pages[index];
          return Column(
            children: [
              const SizedBox(height: 80),

              /// TOP IMAGE
              Image.asset(page.image, height: 260),
              
              const SizedBox(height: 30),

              /// BOTTOM ROUNDED CONTAINER LIKE SCREENSHOT
              Container(
                width: 400,
                height: 450,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      spreadRadius: 2,
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    /// TITLE
                    Text(
                      page.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 30,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// SUBTITLE
                    Text(
                      page.subtitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black38,
                        fontWeight: FontWeight.bold
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// PAGE INDICATOR
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        pages.length,
                        (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 6,
                          width: currentIndex == i ? 18 : 6,
                          decoration: BoxDecoration(
                            color: currentIndex == i
                                ? Colors.black
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// BUTTON 1 — CREATE WALLET
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: const Color(0xFF2563EB),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder:  (_) => const SignupScreen()));
                      },
                      child: const Text("Create Wallet",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// BUTTON 2 — ALREADY HAVE WALLET
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        side:  BorderSide(color: Colors.blue.shade200, width: 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text("I already have a wallet",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                      )
                    ),
                    const SizedBox(height: 20),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                        ),
                        children: [
                          TextSpan(text: "By continuing, you accept our "),
                          TextSpan(
                            text: "Terms & Conditions",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(text: " and "),
                          TextSpan(
                            text: "Privacy Policy",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(text: "."),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
