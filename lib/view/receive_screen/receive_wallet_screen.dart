import 'package:crypto_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ReceiveWalletScreen extends StatefulWidget {
  final String cryptoSymbol;
  final String cryptoName;
  final String cryptoLogo;
  
  const ReceiveWalletScreen({
    super.key,
    required this.cryptoSymbol,
    required this.cryptoName,
    required this.cryptoLogo,
  });

  @override
  State<ReceiveWalletScreen> createState() => _ReceiveWalletScreenState();
}

class _ReceiveWalletScreenState extends State<ReceiveWalletScreen> {
  final String walletAddress = '1A1zP1eP5QGefi2DMPTfTL5SLmv7DivfNa';
  
  void _copyAddress() {
    Clipboard.setData(ClipboardData(text: walletAddress));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Address copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }
  
  void _shareAddress() {
    // Share functionality would go here
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Share functionality'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(onPressed: (){
                    Navigator.pop(context);
                  }, 
                  icon: const Icon(Icons.arrow_back_ios,
                  color: Color(0xFF0500FF),
                  size: 24,)),
                  const Text("Receive",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),),
                  IconButton(
                    onPressed: _shareAddress, 
                    icon: const Icon(Icons.share,
                    color: Color(0xFF0500FF),
                    size: 24,))
                ],
              ),
              const SizedBox(height: 24),
              
              // Crypto Info
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Image.asset(
                        widget.cryptoLogo,
                        width: 50,
                        height: 50,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.cryptoName,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                        ),
                        Text(
                          widget.cryptoSymbol,
                          style: TextStyle(color: Colors.grey[600], fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              
              // QR Code
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: QrImageView(
                  data: walletAddress,
                  version: QrVersions.auto,
                  size: 200.0,
                  backgroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              
              // Address Section
               Text(
                'Your ${widget.cryptoSymbol} Address',
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        walletAddress,
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: 'monospace',
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy, size: 20),
                      onPressed: _copyAddress,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Warning Text
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF0500FF)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber, color: Color(0xFF0500FF), size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Only send ${widget.cryptoSymbol} to this address. Sending other coins may result in permanent loss.',
                        style: const TextStyle(
                          color: Color(0xFF0500FF),
                          fontSize: 12,
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w600
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              
              // Copy Address Button
              CustomButton(
                text: "Copy Address", 
                onPressed: _copyAddress,)
            ],
          ),
        ),
      ),
    );
  }
}