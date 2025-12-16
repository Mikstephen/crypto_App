import 'package:crypto_app/widgets/custom_button.dart';
import 'package:crypto_app/widgets/custom_text_field.dart';
import 'package:crypto_app/widgets/network_status_widget.dart';
import 'package:crypto_app/utils/network_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crypto_app/providers/signin_provider.dart';
import 'package:crypto_app/routes/app_routes.dart';

class SigninScreen extends ConsumerStatefulWidget {
  const SigninScreen({super.key});

  @override
  ConsumerState<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends ConsumerState<SigninScreen> with NetworkHelper {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleContinue() async {
    if (!await checkNetworkBeforeAction(ref, context)) return;
    
    final signupNotifier = ref.read(signinProvider.notifier);
    
    final isValid = signupNotifier.validate(
      _emailController.text,
      _passwordController.text,
    );

    if (isValid) {
      final success = await signupNotifier.signup(
        _emailController.text,
        _passwordController.text,
      );
      
      if (success) {
        Navigator.pushNamed(context, AppRoutes.dashboard);
      }
    }
  }

 
  @override
  Widget build(BuildContext context) {
    final signInstate = ref.watch(signinProvider);
    final signInNotifier = ref.read(signinProvider.notifier);
    return Scaffold(
      backgroundColor: const Color(0xFF0500FF),
      resizeToAvoidBottomInset: false,
      body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const NetworkStatusWidget(),
            Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 20,
                left: 20,
                right: 20,
                bottom: 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset('assets/images/app_logo.png',
                    width: 80,
                    ),
                    const SizedBox(height: 25),
                    const Text("Create Your\n New Account",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    const Text("Join us today! It takes only few steps",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      )),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                ),),
                padding: const EdgeInsets.all(20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 25),
                      const Text("Email",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,)
                      ),
                      const SizedBox(height: 10),
                      CustomTextField(
                        hint: "Enter your email address", 
                        controller: _emailController,
                        onChanged: (value) => signInNotifier.clearEmailError(),
                        ),
                        if (signInstate.emailError != null)
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 6, left: 4),
                            child: Text(
                            signInstate.emailError!,
                            style: const TextStyle(
                              color: Colors.redAccent,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      const SizedBox(height: 20),
                      const Text("Password",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,)
                      ),
                      const SizedBox(height: 10),
                        CustomTextField(
                          controller: _passwordController,
                            hint: "Password",
                            suffixIcon:  IconButton(
                              icon: Icon(
                                 signInstate.isPasswordVisible ?
                                Icons.visibility_rounded : Icons.visibility_off_rounded,
                                color: Colors.grey,
                              ),
                              onPressed: () {
                                signInNotifier.togglePasswordVisibility();
                              },
                            ),
                            obscureText: !signInstate.isPasswordVisible,
                            onChanged: (value) => signInNotifier.clearPasswordError(),
                          ),
                          if (signInstate.passwordError != null)
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 6, left: 4),
                              child: Text(
                                signInstate.passwordError!,
                                style: const TextStyle(
                                  color: Colors.redAccent,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: (){
                                    Navigator.pushNamed(context, AppRoutes.forgetPassword);
                                  },
                                  child: const Text("Forgot Password?",
                                style: TextStyle(
                                  color: Color(0xFF0500FF),
                                  fontWeight: FontWeight.bold,
                                ),)),
                              ],
                            ),
                      const Spacer(),
                      CustomButton(
                        text: signInstate.isLoading ? "Loading..." : "Sign In",
                        onPressed: signInstate.isLoading ? null : _handleContinue),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don't have an account?",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, AppRoutes.signup);
                            },
                            child: const Text("Sign Up",
                            style: TextStyle(
                              color: Color(0xFF0500FF),
                              fontWeight: FontWeight.bold,
                            ),),
                          ),
                        ],),
                    ],),
                ),
              ),
            ),
          ],
      ),
    );
  }
}