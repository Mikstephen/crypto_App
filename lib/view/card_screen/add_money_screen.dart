import 'package:crypto_app/routes/app_routes.dart';
import 'package:crypto_app/utils/network_helper.dart';
import 'package:crypto_app/view/card_screen/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddMoneyScreen extends ConsumerStatefulWidget {
  const AddMoneyScreen({super.key});

  @override
  ConsumerState<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends ConsumerState<AddMoneyScreen> with NetworkHelper{
  // --- MOCK DATA / CONSTANTS (Kept the same) ---
  final Map<String, double> cryptoPricesUSD = {
    'BTC': 60000.0,
    'ETH': 3000.0,
    'USDT': 1.0,
    'BNB': 550.0,
  };

  final Map<String, double> fiatRatesUSD = {
    'USD': 1.0,
    'NGN': 1500.0,
    'EUR': 0.92,
    'GBP': 0.80,
  };

  static const double FEE_PERCENTAGE = 0.015;

  final Map<String, double> cryptoBalances = {
    'BTC': 1.25,
    'ETH': 15.78,
    'USDT': 5000.00,
    'BNB': 50.32,
  };

  // --- STATE VARIABLES (Kept the same) ---
  final List<String> availableCoins = ['BTC', 'ETH', 'USDT', 'BNB'];
  late String selectedCoin;

  final List<String> availableCurrencies = ['USD', 'NGN', 'EUR', 'GBP'];
  late String selectedCurrency;

  final TextEditingController _creditAmountController = TextEditingController();

  double amountToDebitCrypto = 0.0;
  double conversionFeeFiat = 0.0;
  double conversionRate = 0.0;

  // --- Init/Dispose & Core Logic (Kept the same) ---
  @override
  void initState() {
    super.initState();
    selectedCoin = availableCoins.first;
    selectedCurrency = availableCurrencies.first;

    _creditAmountController.text = '1000';
    _creditAmountController.addListener(_calculateConversion);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _calculateConversion();
    });
  }

  @override
  void dispose() {
    _creditAmountController.removeListener(_calculateConversion);
    _creditAmountController.dispose();
    super.dispose();
  }
  
  void _calculateConversion() {
    final double desiredCreditAmount = double.tryParse(_creditAmountController.text) ?? 0.0;
    
    if (desiredCreditAmount <= 0.0) {
      setState(() {
        amountToDebitCrypto = 0.0;
        conversionFeeFiat = 0.0;
        conversionRate = 0.0;
      });
      return;
    }

    final double cryptoPriceUSD = cryptoPricesUSD[selectedCoin] ?? 0.0;
    final double fiatRateUSD = fiatRatesUSD[selectedCurrency] ?? 1.0;
    
    if (cryptoPriceUSD == 0.0) {
      setState(() {
        amountToDebitCrypto = 0.0;
        conversionFeeFiat = 0.0;
        conversionRate = 0.0;
      });
      return;
    }

    final double amountBeforeFeeFiat = desiredCreditAmount / (1.0 - FEE_PERCENTAGE);
    conversionFeeFiat = amountBeforeFeeFiat - desiredCreditAmount;
    final double amountBeforeFeeUSD = amountBeforeFeeFiat / fiatRateUSD;
    amountToDebitCrypto = amountBeforeFeeUSD / cryptoPriceUSD;
    conversionRate = cryptoPriceUSD * fiatRateUSD;
    
    setState(() {});
  }
  // --- END Init/Dispose & Core Logic ---


  // --- MAIN BUILD METHOD (Kept the same) ---
  @override
  Widget build(BuildContext context) {
    final double finalCreditAmount = double.tryParse(_creditAmountController.text) ?? 0.0;
    final double amountToTopUpWithFee = finalCreditAmount + conversionFeeFiat;

    const double commonHorizontalPadding = 20.0;
    final bool insufficientBalance = amountToDebitCrypto > (cryptoBalances[selectedCoin] ?? 0.0);


    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Custom App Bar / Header ---
            Padding(
              padding: const EdgeInsets.fromLTRB(commonHorizontalPadding, 16, commonHorizontalPadding, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.black87),
                  ),
                  const Text(
                    "Fund your card",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // --- Content Area ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: commonHorizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Amount to be credited Section (FIAT INPUT) ---
                    const Text(
                      "You want to debit",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildCreditCard(context), 
        
                    const SizedBox(height: 24),
                    
                    // --- Conversion Details Section ---
                    const Text(
                      "Conversion Details",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    _buildConversionRow("Conversion Rate", "1 $selectedCoin ≈ ${_getFormattedCurrency(conversionRate)}", isRate: true),
                    _buildConversionRow("Fee (${(FEE_PERCENTAGE * 100).toStringAsFixed(1)}%)", "- ${_getFormattedCurrency(conversionFeeFiat)}", isFee: true),
                    
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0),
                      child: Divider(height: 1, color: Colors.black12),
                    ),

                    _buildConversionRow("Total Fiat Debited", "= ${_getFormattedCurrency(amountToTopUpWithFee)}", isTotal: true),
        
                    const SizedBox(height: 24),

                    // --- Amount to be debited Section (CRYPTO) ---
                    const Text(
                      "You will credit",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildDebitCard(context),
                  ],
                ),
              ),
            ),
        
            // --- BOTTOM SECTION (Error and Button) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: commonHorizontalPadding),
              child: Column(
                children: [
                  // --- OVERDRAFT WARNING ---
                  if (insufficientBalance)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.red.shade400),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.warning_amber_rounded, color: Colors.red),
                            const SizedBox(width: 10),
                            Flexible(
                              child: Text(
                                "Insufficient **$selectedCoin** balance. Required: ${amountToDebitCrypto.toStringAsFixed(selectedCoin == 'BTC' ? 4 : 2)}. Available: ${(cryptoBalances[selectedCoin] ?? 0.0).toStringAsFixed(selectedCoin == 'BTC' ? 4 : 2)}.",
                                style: const TextStyle(color: Colors.red, fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  
                  // --- Continue Button ---
                  CustomButton(
                    text: 'Continue', 
                    onPressed: insufficientBalance || finalCreditAmount <= 0.0
                        ? null
                        : () async {
                          
                            final hasNetwork = await checkNetworkBeforeAction(ref, context);
                            if (hasNetwork) {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.reviewTransaction,
                                arguments: {
                                  'selectedCurrency': selectedCurrency,
                                  'selectedCoin': selectedCoin,
                                  'amountToDebit': amountToDebitCrypto,
                                  'conversionRate': conversionRate,
                                  'fee': conversionFeeFiat,
                                  'amountToCredit': finalCreditAmount,
                                },
                              );
                            }
                          
                        }),
                  const SizedBox(height: 10), 
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Utility Functions (Updated to include logo logic) ---

  String _getCurrencySymbol(String currency) {
    const Map<String, String> currencySymbols = {
      'USD': '\$',
      'NGN': '₦',
      'EUR': '€',
      'GBP': '£',
    };
    return currencySymbols[currency] ?? '';
  }

  String _getFormattedCurrency(double amount) {
    return "${_getCurrencySymbol(selectedCurrency)}${amount.toStringAsFixed(2)}";
  }

  // --- NEW: Helper to get a logo widget based on the code ---
  Widget _getAssetLogoWidget(String code) {
    // --- Fiat Currency Icons ---
    if (code == 'USD') {
      return const CircleAvatar(
        radius: 12,
        backgroundColor: Colors.green,
        child: Text('\$', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
      );
    } else if (code == 'EUR') {
      return const CircleAvatar(
        radius: 12,
        backgroundColor: Colors.blue,
        child: Text('€', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
      );
    } else if (code == 'GBP') {
      return const CircleAvatar(
        radius: 12,
        backgroundColor: Colors.red,
        child: Text('£', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
      );
    } else if (code == 'NGN') {
      // Nigerian Naira (use a subtle representation)
      return const CircleAvatar(
        radius: 12,
        backgroundColor: Colors.lightGreen,
        child: Text('₦', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
      );
    }
    
    // --- Crypto Currency Icons (If you had actual asset files, you would use Image.asset here) ---
    // Placeholder using colored CircleAvatar with first letter
    Color cryptoColor;
    switch (code) {
      case 'BTC':
        cryptoColor = Colors.orange.shade600;
        break;
      case 'ETH':
        cryptoColor = Colors.grey.shade700;
        break;
      case 'USDT':
        cryptoColor = Colors.green.shade400;
        break;
      case 'BNB':
        cryptoColor = Colors.yellow.shade700;
        break;
      default:
        cryptoColor = Colors.blueGrey;
        break;
    }

    return CircleAvatar(
      radius: 12,
      backgroundColor: cryptoColor,
      child: Text(
        code.substring(0, 1), 
        style: const TextStyle(
          color: Colors.white, 
          fontSize: 14, 
          fontWeight: FontWeight.bold
        ),
      ),
    );
  }
  // --- END NEW HELPER ---

  

  // --- Widget Builders (Revised to use logo) ---

  Widget _buildDebitCard(BuildContext context) {
    final double currentCryptoBalance = cryptoBalances[selectedCoin] ?? 0.0;
    final int precision = selectedCoin == 'BTC' ? 4 : 2;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side: Coin Dropdown, Logo & Balance
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- DROPDOWN BUTTON WITH LOGO ---
              Row(
                children: [
                  _getAssetLogoWidget(selectedCoin), // 👈 LOGO
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: selectedCoin,
                    icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
                    elevation: 0,
                    padding: EdgeInsets.zero, 
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black, 
                    ),
                    underline: Container(), 
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          selectedCoin = newValue;
                          _calculateConversion();
                        });
                      }
                    },
                    items: availableCoins.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              // --- Balance Display ---
              Padding(
                padding: const EdgeInsets.only(left: 4.0), // Align with dropdown content
                child: Text(
                  "Available Bal: ${currentCryptoBalance.toStringAsFixed(precision)} $selectedCoin",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
            ],
          ),
          // Right side: Calculated Debit Amount
          Text(
            amountToDebitCrypto.toStringAsFixed(precision),
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConversionRow(String label, String value, {bool isRate = false, bool isFee = false, bool isTotal = false}) {
    // ... (kept the same)
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              color: isTotal ? Colors.black : Colors.grey.shade700,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              color: isTotal || isRate ? Colors.black : (isFee ? Colors.red.shade600 : Colors.black), 
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreditCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), 
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side: Currency Dropdown with Logo
          Row(
            children: [
              _getAssetLogoWidget(selectedCurrency), // 👈 LOGO
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: selectedCurrency,
                icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
                elevation: 0,
                padding: EdgeInsets.zero,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                underline: Container(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      selectedCurrency = newValue;
                      _calculateConversion();
                    });
                  }
                },
                items: availableCurrencies.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
            ],
          ),
          // Right side: Amount Input Field
          Expanded(
            child: TextField(
              controller: _creditAmountController,
              textAlign: TextAlign.right,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
              ],
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
              decoration: InputDecoration(
                hintText: '0.00',
                prefixText: _getCurrencySymbol(selectedCurrency),
                prefixStyle: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
                border: InputBorder.none,
                isDense: true, 
                contentPadding: EdgeInsets.zero, 
              ),
              onChanged: (value) => setState(() {}),
            ),
          ),
        ],
      ),
    );
  }
}