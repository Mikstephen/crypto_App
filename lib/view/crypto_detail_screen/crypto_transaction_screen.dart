import 'package:flutter/material.dart';

class CryptoTransactionHistoryScreen extends StatefulWidget {
  final String cryptoSymbol;
  final String cryptoName;
  final String cryptoLogo;
  
  const CryptoTransactionHistoryScreen({
    super.key,
    required this.cryptoSymbol,
    required this.cryptoName,
    required this.cryptoLogo,
  });

  @override
  State<CryptoTransactionHistoryScreen> createState() => _CryptoTransactionHistoryScreenState();
}

class _CryptoTransactionHistoryScreenState extends State<CryptoTransactionHistoryScreen> {
  // Mock data for transactions
  final List<Map<String, dynamic>> _transactions = [
    {
      'type': 'Sent',
      'amount': '0.5000',
      'fiatAmount': '\$15,000.00',
      'date': '2025-12-05',
      'icon': Icons.arrow_upward,
      'color': Colors.red,
    },
    {
      'type': 'Received',
      'amount': '0.1250',
      'fiatAmount': '\$3,750.00',
      'date': '2025-12-04',
      'icon': Icons.arrow_downward,
      'color': Colors.green,
    },
    {
      'type': 'Sent',
      'amount': '0.0100',
      'fiatAmount': '\$300.00',
      'date': '2025-12-03',
      'icon': Icons.arrow_upward,
      'color': Colors.red,
    },
    {
      'type': 'Received',
      'amount': '1.0000',
      'fiatAmount': '\$30,000.00',
      'date': '2025-12-02',
      'icon': Icons.arrow_downward,
      'color': Colors.green,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Custom Header Section: Back Button + Crypto Info ---
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0, left: 4.0, right: 16.0),
              child: Row(
                children: <Widget>[
                  // **1. Back Button**
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Color(0xff0050ff)),
                    onPressed: () {
                      // This pops the current screen off the navigation stack
                      Navigator.of(context).pop(); 
                    },
                  ),
                  const SizedBox(width: 60),
                  // **2. Crypto Logo/Icon**
                  CircleAvatar(
                    radius: 20, // Slightly smaller for better alignment
                    backgroundColor: Colors.transparent,
                    // Note: Assuming 'widget.cryptoLogo' is a valid asset path
                    child: Image.asset(
                      widget.cryptoLogo,
                      width: 30,
                      height: 30 ,// Placeholder icon for simplicity
                    ),
                  ),
                  Text(
                      widget.cryptoName,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),  
                ],
              ),
            ),
            
        
            // --- Transaction List Header ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Recent Activity',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
        
            // --- Transaction List ---
            Expanded(
              child: ListView.builder(
                itemCount: _transactions.length,
                itemBuilder: (context, index) {
                  final transaction = _transactions[index];
                  return _buildTransactionTile(transaction);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget for a single transaction item ---
  Widget _buildTransactionTile(Map<String, dynamic> transaction) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      elevation: 1, // Subtle lift
      child: ListTile(
        leading: Image.asset(
          widget.cryptoLogo,
          width: 40,
          height: 40,
        ),
        title: Text(
          transaction['type'] as String,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          transaction['date'] as String,
          style: TextStyle(color: Colors.grey[600]),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            // Crypto Amount
            Text(
              '${transaction['amount']} ${widget.cryptoSymbol}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: transaction['color'] as Color,
              ),
            ),
            const SizedBox(height: 4),
            // Fiat Equivalent
            Text(
              transaction['fiatAmount'] as String,
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}