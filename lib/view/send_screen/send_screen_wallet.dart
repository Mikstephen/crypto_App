import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crypto_app/utils/network_helper.dart';

class SendScreenWallet extends ConsumerStatefulWidget {
  final String cryptoSymbol;
  final String cryptoName;
  final String cryptoLogo;
  
  const SendScreenWallet({
    super.key,
    required this.cryptoSymbol,
    required this.cryptoName,
    required this.cryptoLogo,
  });

  @override
  ConsumerState<SendScreenWallet> createState() => _SendScreenWalletState();
}

class _SendScreenWalletState extends ConsumerState<SendScreenWallet> with NetworkHelper {
  final TextEditingController _recipientController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  late String selectedCrypto;
  double balance = 0.00234567;
  
  @override
  void initState() {
    super.initState();
    selectedCrypto = widget.cryptoSymbol;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Color(0xFF0500FF),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  const Text(
                    'Send',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Crypto Selection
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Image.asset(
                        widget.cryptoLogo,
                        width: 40,
                        height: 40,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.cryptoName,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                        ),
                        Text(
                          'Balance: ${balance.toStringAsFixed(8)}',
                          style: TextStyle(color: Colors.grey[600], fontSize: 14),
                        ),
                      ],
                    ),
                    
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Recipient Address
              const Text(
                'Recipient',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _recipientController,
                decoration: InputDecoration(
                  hintText: 'Enter wallet address or scan QR',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                    // borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF0500FF), width: 2),
                  ),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.qr_code_scanner),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.content_paste),
                        onPressed: () async {
                          final data = await Clipboard.getData('text/plain');
                          if (data?.text != null) {
                            _recipientController.text = data!.text!;
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              // Amount
              const Text(
                'Amount',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: '0.00',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF0500FF), width: 2),
                  ),
                  suffixText: selectedCrypto,
                  suffixStyle: TextStyle(color: Colors.grey[600]),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      _amountController.text = (balance * 0.25).toStringAsFixed(8);
                    },
                    child: const Text('25%',
                    style: TextStyle(
                      color: Color(0xFF0500FF),)
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      _amountController.text = (balance * 0.5).toStringAsFixed(8);
                    },
                    child: const Text('50%',
                    style: TextStyle(
                      color: Color(0xFF0500FF),)),
                  ),
                  TextButton(
                    onPressed: () {
                      _amountController.text = (balance * 0.75).toStringAsFixed(8);
                    },
                    child: const Text('75%',
                    style: TextStyle(
                      color: Color(0xFF0500FF),)),
                  ),
                  TextButton(
                    onPressed: () {
                      _amountController.text = balance.toStringAsFixed(8);
                    },
                    child: const Text('MAX',
                    style: TextStyle(
                      color: Color(0xFF0500FF),),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Network Fee
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Network Fee',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      '0.00001 ${widget.cryptoName}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 150),
              
              // Send Button
              CustomButton(
                text: "Send", 
                onPressed: () async{
                    // Handle send action
                    if (await checkNetworkBeforeAction(ref, context)){
                      if (_recipientController.text.isNotEmpty && 
                        _amountController.text.isNotEmpty) {
                      _showConfirmationDialog();
                    }
                    }
                    
                  } 
              )
            ],
          ),
        ),
      ),
    );
  }
  
  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Transaction'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('To: ${_recipientController.text}'),
            const SizedBox(height: 8),
            Text('Amount: ${_amountController.text} $selectedCrypto'),
            const SizedBox(height: 8),
            Text('Network Fee: 0.00001 ${widget.cryptoName}}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle actual send
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}
