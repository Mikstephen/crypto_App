import 'package:crypto_app/view/card_screen/success_screen.dart';
import 'package:crypto_app/view/card_screen/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class ReviewTransactionScreen extends StatefulWidget {
  final String selectedCurrency;
  final String selectedCoin;
  final double amountToDebit;
  final double conversionRate;
  final double fee;
  final double amountToCredit;

  const ReviewTransactionScreen({
    super.key,
    required this.selectedCurrency,
    required this.selectedCoin,
    required this.amountToDebit,
    required this.conversionRate,
    required this.fee,
    required this.amountToCredit,
  });

  @override
  State<ReviewTransactionScreen> createState() =>
      _ReviewTransactionScreenState();
}

class _ReviewTransactionScreenState extends State<ReviewTransactionScreen> {
  String _getCurrencySymbol(String c) {
    const s = {'USD': '\$', 'NGN': '₦', 'EUR': '€', 'GBP': '£'};
    return s[c] ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              // --- Back Button ---
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios, size: 20),
                padding: EdgeInsets.zero,
              ),

              const SizedBox(height: 10),

              // --- Title ---
              const Text(
                "Review Transaction",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 25),

              // --- Summary Card ---
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    _buildRow("Transaction Type", "Wallet Funding"),
                    const SizedBox(height: 20),
                    _buildRow(
                      "Amount to be Debited",
                      "${_getCurrencySymbol(widget.selectedCurrency)}${widget.amountToCredit.toStringAsFixed(2)}",
                      valueColor: Colors.green[700],
                    ),
                    const SizedBox(height: 20),
                    const Divider(),
                    const SizedBox(height: 20),
                    _buildRow(
                      "Conversion Rate",
                      "1 ${widget.selectedCoin} = ${_getCurrencySymbol(widget.selectedCurrency)}${widget.conversionRate.toStringAsFixed(2)}",
                    ),
                    const SizedBox(height: 20),
                    _buildRow(
                      "Fee (1.5%)",
                      "${_getCurrencySymbol(widget.selectedCurrency)}${widget.fee.toStringAsFixed(2)}",
                      valueColor: Colors.red,
                    ),
                    const SizedBox(height: 20),
                    _buildRow("Crypto to Recieve",
                    "${widget.amountToDebit.toStringAsFixed(widget.selectedCoin == 'BTC' ? 4 : 2)} ${widget.selectedCoin}"),
                  ],
                ),
              ),

              const Spacer(),

              // --- Button ---
              CustomButton(
                text: "Fund Card",
                onPressed: () {
                  // TODO: handle payment
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>  TransactionSuccessScreen(
                    amount: widget.amountToDebit.toStringAsFixed(2),
                    crypto: widget.selectedCoin,
                    wallet: ""
                  )));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value, {Color? valueColor}) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: Colors.grey[700],
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }
}
