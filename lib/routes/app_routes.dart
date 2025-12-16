import 'package:crypto_app/view/card_screen/review_transaction_screen.dart';
import 'package:flutter/material.dart';
import '../view/onboarding_screen/splash_screen.dart';
import '../view/signup_screen/signup_screen.dart';
import '../view/signup_screen/verification_screen.dart';
import '../view/signin_screen/signin_screen.dart';
import '../view/forget_password/forget_password_screen.dart';
import '../view/forget_password/update_password_screen.dart';
import '../view/account_setup_screen/wallet_start_up.dart';
import '../view/account_setup_screen/wallet_setup.dart';
import '../view/account_setup_screen/secret_phrase_screen.dart';
import '../view/account_setup_screen/setup_faceid_screen.dart';
import '../view/dashboard_screen/dashboard_screen.dart';
import '../view/send_screen/send_screen.dart';
import '../view/receive_screen/receive_screen.dart';
import '../view/swap_screen/swap_screen.dart';
import '../view/card_screen/card_screen.dart';
import '../view/card_screen/add_money_screen.dart';
import '../view/card_screen/details_card_screen.dart';
import '../view/card_screen/fund_card_screen.dart';
import '../view/card_screen/unlink_card_screen.dart';
import '../view/card_screen/withdraw_screen.dart';
import '../view/crypto_detail_screen/crypto_detail_screen.dart';
import '../view/crypto_detail_screen/crypto_transaction_screen.dart';
import '../view/transaction_history/transaction_history_screen.dart';
import '../view/notification_screen/notification_screen.dart';
import '../view/more_screen/more_screen.dart';
import '../view/more_screen/profile_screen.dart';
import '../view/more_screen/security_screen.dart';
import '../view/no_internet_screen/no_internet_screen.dart';
import '../view/more_screen/notification_setting_screen.dart';
import '../view/more_screen/watchlist_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String signup = '/signup';
  static const String verification = '/verification';
  static const String signin = '/signin';
  static const String forgetPassword = '/forget-password';
  static const String updatePassword = '/update-password';
  static const String walletStartup = '/wallet-startup';
  static const String walletSetup = '/wallet-setup';
  static const String secretPhrase = '/secret-phrase';
  static const String setupFaceId = '/setup-faceid';
  static const String dashboard = '/dashboard';
  static const String send = '/send';
  static const String sendWallet = '/send-wallet';
  static const String receive = '/receive';
  static const String receiveWallet = '/receive-wallet';
  static const String swap = '/swap';
  static const String card = '/card';
  static const String addMoney = '/add-money';
  static const String cardDetails = '/card-details';
  static const String fundCard = '/fund-card';
  static const String reviewTransaction = '/review-transaction';
  static const String success = '/success';
  static const String unlinkCard = '/unlink-card';
  static const String withdraw = '/withdraw';
  static const String cryptoDetail = '/crypto-detail';
  static const String cryptoTransaction = '/crypto-transaction';
  static const String receivedCryptoTransaction = '/received-crypto-transaction';
  static const String sentCryptoTransaction = '/sent-crypto-transaction';
  static const String transactionHistory = '/transaction-history';
  static const String notifications = '/notifications';
  static const String more = '/more';
  static const String profile = '/profile';
  static const String security = '/security';
  static const String noInternet = '/no-internet';
  static const String notificationSetting = '/notification-setting';
  static const String watchlist = '/watchlist';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case verification:
        return MaterialPageRoute(builder: (_) => const VerificationScreen());
      case signin:
        return MaterialPageRoute(builder: (_) => const SigninScreen());
      case forgetPassword:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());
      case updatePassword:
        return MaterialPageRoute(builder: (_) => const UpdatePasswordScreen());
      case walletStartup:
        return MaterialPageRoute(builder: (_) => const WalletStartUp());
      case walletSetup:
        return MaterialPageRoute(builder: (_) => const WalletSetup());
      case secretPhrase:
        return MaterialPageRoute(builder: (_) => const SecretPhraseScreen());
      case setupFaceId:
        return MaterialPageRoute(builder: (_) => const SetupFaceidScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case send:
        return MaterialPageRoute(builder: (_) => const SendScreen());
      case receive:
        return MaterialPageRoute(builder: (_) => const ReceiveScreen());
      case swap:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => SwapScreen(onBackPressed: args?['onBackPressed']),
        );
      case card:
        return MaterialPageRoute(builder: (_) => const CardScreen());
      case addMoney:
        return MaterialPageRoute(builder: (_) => const AddMoneyScreen());
      case cardDetails:
        return MaterialPageRoute(builder: (_) => const DetailsCardScreen());
      case fundCard:
        return MaterialPageRoute(builder: (_) => const FundCardScreen());
      case reviewTransaction:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => ReviewTransactionScreen(
            selectedCurrency: args?['selectedCurrency'] ?? '',
            selectedCoin: args?['selectedCoin'] ?? '',
            amountToDebit: args?['amountToDebit'] ?? 0.0,
            conversionRate: args?['conversionRate'] ?? 0.0,
            fee: args?['fee'] ?? 0.0,
            amountToCredit: args?['amountToCredit'] ?? 0.0,
          ),
        );
      case unlinkCard:
        return MaterialPageRoute(builder: (_) => const UnlinkCardScreen());
      case withdraw:
        return MaterialPageRoute(builder: (_) => const WithdrawScreen());
      case cryptoDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => CryptoDetailScreen(
            imagePath: args?['imagePath'] ?? '',
            name: args?['name'] ?? '',
            symbol: args?['symbol'] ?? '',
            price: args?['price'] ?? '',
            percentage: args?['percentage'] ?? '',
            amount: args?['amount'] ?? '',
          ),
        );
      case cryptoTransaction:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => CryptoTransactionHistoryScreen(
            cryptoSymbol: args?['cryptoSymbol'] ?? '',
            cryptoName: args?['cryptoName'] ?? '',
            cryptoLogo: args?['cryptoLogo'] ?? '',
          ),
        );
      case transactionHistory:
        return MaterialPageRoute(builder: (_) => const TransactionHistoryScreen());
      case notifications:
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      case more:
        return MaterialPageRoute(builder: (_) => const MoreScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case security:
        return MaterialPageRoute(builder: (_) => const SecurityScreen());
        case notificationSetting:
        return MaterialPageRoute(builder: (_) => const NotificationSettingScreen());
        case watchlist:
        return MaterialPageRoute(builder: (_) => const WatchlistScreen());
      case noInternet:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => NoInternetScreen(onRetry: args?['onRetry'] ?? () {}),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}