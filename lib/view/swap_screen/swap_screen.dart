import 'dart:ui';

import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class SwapScreen extends StatefulWidget {
  final String? cryptoSymbol;
  final String? cryptoName;
  final String? cryptoLogo;
  final VoidCallback? onBackPressed;
  
  const SwapScreen({
    super.key,
    this.cryptoSymbol,
    this.cryptoName,
    this.cryptoLogo,
    this.onBackPressed,
  });

  @override
  State<SwapScreen> createState() => _SwapScreenState();
}

class _SwapScreenState extends State<SwapScreen> {
  final TextEditingController _payController = TextEditingController(text: '1');
  final TextEditingController _receiveController = TextEditingController();
  
  String selectedPayCurrency = 'USDT';
  String selectedReceiveCurrency = 'BUSD';
  
  final List<String> availableCoins = ['USDT', 'BUSD', 'BTC', 'ETH', 'BNB', 'ADA'];
  
  double payBalance = 1200.00;
  double receiveBalance = 0.0;
  double exchangeRate = 1.00038982;
  double fees = 0.0083571;
  double slippage = 0.5;
  
  @override
  void initState() {
    super.initState();
    _payController.text = '1';
    _calculateReceiveAmount();
  }
  
  void _calculateReceiveAmount() {
    double payAmount = double.tryParse(_payController.text) ?? 0;
    double receiveAmount = payAmount * exchangeRate;
    _receiveController.text = receiveAmount.toStringAsFixed(8);
  }
  
  void _onPayAmountChanged(String value) {
    setState(() {
      _calculateReceiveAmount();
    });
  }
  
  void _showCurrencySelector(bool isPaySection) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Currency',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...availableCoins.map((coin) => ListTile(
              leading: _getCurrencyIcon(coin),
              title: Text(coin),
              onTap: () {
                setState(() {
                  if (isPaySection) {
                    selectedPayCurrency = coin;
                  } else {
                    selectedReceiveCurrency = coin;
                  }
                  _calculateReceiveAmount();
                });
                Navigator.pop(context);
              },
            )),
          ],
        ),
      ),
    );
  }
  
  void _swapCurrencies() {
    setState(() {
      // Swap currencies
      String tempCurrency = selectedPayCurrency;
      selectedPayCurrency = selectedReceiveCurrency;
      selectedReceiveCurrency = tempCurrency;
      
      // Swap balances
      double tempBalance = payBalance;
      payBalance = receiveBalance;
      receiveBalance = tempBalance;
      
      // Recalculate
      _calculateReceiveAmount();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.white,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Header
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: (){
                      if (widget.onBackPressed != null) {
                        widget.onBackPressed!();
                      } else {
                        Navigator.pop(context);
                      }
                    }, icon: const Icon(  
                      Icons.arrow_back_ios,
                      color: Color(0xFF0500FF),
                    ),),
                  const Text(
                    "Swap Coin",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                      onPressed: (){}, 
                      icon: SvgPicture.asset('assets/icons/document.svg',
                      width: 40,
                      color: const Color(0xFF0500FF),
                      )),
                ],
              ),
              const SizedBox(height: 30),
              
              // Currency cards with overlay swap button
              Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    children: [
                      _buildCurrencyCard(
                        title: 'You pay',
                        balance: payBalance,
                        currency: selectedPayCurrency,
                        controller: _payController,
                        amount: '-\$${_payController.text}',
                        isPaySection: true,
                      ),
                      const SizedBox(height: 16),
                      _buildCurrencyCard(
                        title: 'You receive',
                        balance: receiveBalance,
                        currency: selectedReceiveCurrency,
                        controller: _receiveController,
                        amount: '-\$${_receiveController.text}',
                        isPaySection: false,
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: _swapCurrencies,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:  Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Icon(
                        Icons.swap_vert,
                        color: Colors.black,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 30),
              CustomButton(
                text: 'Swap',
                onPressed: (){}
                ),
              
              // Approve swap button
              /*Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0EA5E9), Color(0xFF3B82F6)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    // Handle swap approval
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Approve swap',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),*/
              
              const SizedBox(height: 30),
              
              // Transaction details
              _buildDetailRow('Rate:', '1 USDT=${exchangeRate.toStringAsFixed(8)} BUSD'),
              const SizedBox(height: 12),
              _buildDetailRow('Fees:', '\$${fees.toStringAsFixed(7)}'),
              const SizedBox(height: 12),
              _buildDetailRow('Slippage:', '$slippage%'),
              const SizedBox(height: 12),
              _buildDetailRow('Price impact:', '0%'),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildCurrencyCard({
    required String title,
    required double balance,
    required String currency,
    required TextEditingController controller,
    required String amount,
    required bool isPaySection,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            //color: Colors.grey.withOpacity(0.3),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black.withValues(alpha: 0.1),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha:0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
      child: Column(
        children: [
          // Title and Balance row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                ),
              ),
              Row(
                children: [
                  const Text(
                    'Balance: ',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    '${balance.toStringAsFixed(2)} USDT',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (isPaySection)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade700,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Max',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Currency and Amount row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Currency selector
              GestureDetector(
                onTap: () => _showCurrencySelector(isPaySection),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color:  Colors.grey.shade200,
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _getCurrencyIcon(currency),
                      const SizedBox(width: 8),
                      Text(
                        currency,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.grey.shade400,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              
              // Amount input
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(left: 16),
                  child: TextField(
                    controller: controller,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                    ],
                    onChanged: isPaySection ? _onPayAmountChanged : null,
                    readOnly: !isPaySection,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: '0.0',
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 24,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
        ),
      ),
    );
  }
  
  Widget _getCurrencyIcon(String currency) {
    final Map<String, Color> colors = {
      'USDT': Colors.green.shade400,
      'BUSD': Colors.yellow.shade700,
      'BTC': Colors.orange,
      'ETH': Colors.blue.shade600,
      'BNB': Colors.amber,
      'ADA': Colors.blue.shade800,
    };
    
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: colors[currency] ?? Colors.grey,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          currency[0],
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
  
  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
  
  @override
  void dispose() {
    _payController.dispose();
    _receiveController.dispose();
    super.dispose();
  }
}