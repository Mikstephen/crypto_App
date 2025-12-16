import 'package:crypto_app/utils/navigation_helper.dart';
import 'package:crypto_app/view/more_screen/more_screen.dart';
import 'package:crypto_app/view/swap_screen/swap_screen.dart';
import 'package:crypto_app/view/card_screen/card_screen.dart';
import 'package:crypto_app/view/no_internet_screen/no_internet_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../widgets/crypto_asset_item.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  bool _hasInternet = true;// Add connectivity state
  bool _isBalanceVisible = false;

  Widget _getSelectedScreen() {
    if (!_hasInternet) {
      return NoInternetScreen(
        onRetry: () {
          setState(() {
            _hasInternet = true; // Reset connectivity
          });
        },
      );
    }
    
    switch (_selectedIndex) {
      case 0:
        return _buildHomeScreen();
      case 1:
        return SwapScreen(
          onBackPressed: () {
            setState(() {
              _selectedIndex = 0; // Go back to home tab
            });
          },
        );
      case 2:
        return const CardScreen();
      case 3:
        return const MoreScreen();
      default:
        return _buildHomeScreen();
    }
  }

  Widget _buildHomeScreen() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                const Text(
                  "Portfolio",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                  ),
                ),
                const Spacer(),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    onPressed: () {
                      NavigationHelper.goToTransactionHistory(context);
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/document.svg',
                      width: 22,
                      color: Color(0xFF0500FF),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    onPressed: () {
                      NavigationHelper.goToNotifications(context);
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/notification.svg',
                      width: 22,
                      color: Color(0xFF0500FF),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            
            // Balance
            Row(
              children: [
                Text(
                  "Total Balance",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _isBalanceVisible = !_isBalanceVisible;
                    });
                  }, 
                  icon: _isBalanceVisible ? const Icon(Icons.visibility) : const Icon(Icons.visibility_off),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              _isBalanceVisible ? "\$567,000.93" : "••••••••",
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 40,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text(
                  "-\$0.12",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(width: 4),
                const Text(
                  "(0.18%)",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "today",
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            
            // Actions
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.arrow_upward_rounded,
                    label: 'Send',
                    onTap: () {
                      NavigationHelper.goToSend(context);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.arrow_downward_rounded,
                    label: 'Receive',
                    onTap: () {
                      NavigationHelper.goToReceive(context);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.wallet,
                    label: 'Buy',
                    onTap: () {
                      // Buy action
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.swap_horiz_rounded,
                    label: 'Swap',
                    onTap: () {
                      setState(() {
                        _selectedIndex = 1;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            
            // Assets Header
            const Text(
              "Assets",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 20),
            
            // Assets List
            CryptoAssetItem(
              imagePath: 'assets/images/ether.png',
              name: 'Ethereum',
              symbol: '0.000045 ETH',
              price: '\$13.93',
              percentage: '- 0.12%',
              amount: '\$0.12',
              onTap: () => NavigationHelper.goToCryptoDetail(
                context,
                imagePath: 'assets/images/ether.png',
                name: 'Ethereum',
                symbol: '0.000045 ETH',
                price: '\$13.93',
                percentage: '- 0.12%',
                amount: '\$0.12',
              ),
            ),
            CryptoAssetItem(
              imagePath: 'assets/images/solana.png',
              name: 'Solana',
              symbol: '0.002 SOL',
              price: '\$13.93',
              percentage: '- 0.15%',
              amount: '\$0.12',
              isLast: false,
              onTap: () => NavigationHelper.goToCryptoDetail(
                context,
                imagePath: 'assets/images/solana.png',
                name: 'Solana',
                symbol: '0.002 SOL',
                price: '\$13.93',
                percentage: '- 0.15%',
                amount: '\$0.12',
              ),
            ),
            CryptoAssetItem(
              imagePath: 'assets/images/usdc.png',
              name: 'USD Coin',
              symbol: '1,250 USDC',
              price: '\$1,250.00',
              percentage: '0.00%',
              amount: '\$0.00',
              isLast: false,
              onTap: () => NavigationHelper.goToCryptoDetail(
                context,
                imagePath: 'assets/images/usdc.png',
                name: 'USD Coin',
                symbol: '1,250 USDC',
                price: '\$1,250.00',
                percentage: '0.00%',
                amount: '\$0.00',
              ),
            ),
            CryptoAssetItem(
              imagePath: 'assets/images/bitcoin.png',
              name: 'Bitcoin',
              symbol: '0.00012 BTC',
              price: '\$5.40',
              percentage: '+ 1.23%',
              amount: '\$0.07',
              isLast: false,
              onTap: () => NavigationHelper.goToCryptoDetail(
                context,
                imagePath: 'assets/images/bitcoin.png',
                name: 'Bitcoin',
                symbol: '0.00012 BTC',
                price: '\$5.40',
                percentage: '+ 1.23%',
                amount: '\$0.07',
              ),
            ),
            CryptoAssetItem(
              imagePath: 'assets/images/cardano.png',
              name: 'Cardano',
              symbol: '125 ADA',
              price: '\$43.75',
              percentage: '+ 2.14%',
              amount: '\$0.92',
              isLast: false,
              onTap: () => NavigationHelper.goToCryptoDetail(
                context,
                imagePath: 'assets/images/cardano.png',
                name: 'Cardano',
                symbol: '125 ADA',
                price: '\$43.75',
                percentage: '+ 2.14%',
                amount: '\$0.92',
              ),
            ),
            CryptoAssetItem(
              imagePath: 'assets/images/polygon.png',
              name: 'Polygon',
              symbol: '50 MATIC',
              price: '\$37.50',
              percentage: '- 0.45%',
              amount: '\$0.17',
              isLast: true,
              onTap: () => NavigationHelper.goToCryptoDetail(
                context,
                imagePath: 'assets/images/polygon.png',
                name: 'Polygon',
                symbol: '50 MATIC',
                price: '\$37.50',
                percentage: '- 0.45%',
                amount: '\$0.17',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(16),
      elevation: 0.5,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: const Color(0xFF0500FF),
                size: 24,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _getSelectedScreen(),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 0,
        selectedItemColor: const Color(0xFF0500FF),
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Swap',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card_outlined),
            activeIcon: Icon(Icons.credit_card),
            label: 'Card',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'More',
          ),
        ],
      ),
    );
  }
}