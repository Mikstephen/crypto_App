import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class NavigationHelper {
  static void pushNamed(BuildContext context, String routeName, {Object? arguments}) {
    Navigator.pushNamed(context, routeName, arguments: arguments);
  }

  static void pushReplacementNamed(BuildContext context, String routeName, {Object? arguments}) {
    Navigator.pushReplacementNamed(context, routeName, arguments: arguments);
  }

  static void pushNamedAndClearStack(BuildContext context, String routeName, {Object? arguments}) {
    Navigator.pushNamedAndRemoveUntil(context, routeName, (route) => false, arguments: arguments);
  }

  static void pop(BuildContext context, [Object? result]) {
    Navigator.pop(context, result);
  }

  static void popUntil(BuildContext context, String routeName) {
    Navigator.popUntil(context, ModalRoute.withName(routeName));
  }

  // Specific navigation methods for common flows
  static void goToSignup(BuildContext context) {
    pushNamed(context, AppRoutes.signup);
  }

  static void goToSignin(BuildContext context) {
    pushNamed(context, AppRoutes.signin);
  }

  static void goToDashboard(BuildContext context) {
    pushNamedAndClearStack(context, AppRoutes.dashboard);
  }

  static void goToVerification(BuildContext context, String email) {
    pushNamed(context, AppRoutes.verification, arguments: {'email': email});
  }

  static void goToCryptoDetail(BuildContext context, {
    required String imagePath,
    required String name,
    required String symbol,
    required String price,
    required String percentage,
    required String amount,
  }) {
    pushNamed(context, AppRoutes.cryptoDetail, arguments: {
      'imagePath': imagePath,
      'name': name,
      'symbol': symbol,
      'price': price,
      'percentage': percentage,
      'amount': amount,
    });
  }

  static void goToSend(BuildContext context) {
    pushNamed(context, AppRoutes.send);
  }

  static void goToReceive(BuildContext context) {
    pushNamed(context, AppRoutes.receive);
  }

  static void goToSwap(BuildContext context, {VoidCallback? onBackPressed}) {
    pushNamed(context, AppRoutes.swap, arguments: {'onBackPressed': onBackPressed});
  }

  static void goToTransactionHistory(BuildContext context) {
    pushNamed(context, AppRoutes.transactionHistory);
  }

  static void goToNotifications(BuildContext context) {
    pushNamed(context, AppRoutes.notifications);
  }

  static void goToProfile(BuildContext context) {
    pushNamed(context, AppRoutes.profile);
  }

  static void goToSecurity(BuildContext context) {
    pushNamed(context, AppRoutes.security);
  }
}