import 'package:crypto_app/view/crypto_detail_screen/crypto_transaction_screen.dart';
import 'package:crypto_app/view/receive_screen/receive_wallet_screen.dart';
import 'package:crypto_app/view/send_screen/send_screen_wallet.dart';
import 'package:crypto_app/view/swap_screen/swap_screen.dart';
import 'package:flutter/material.dart';
import 'sent_crypto_transaction_screen.dart';
import 'received_crypto_transaction_screen.dart';

class CryptoDetailScreen extends StatelessWidget {
  final String imagePath;
  final String name;
  final String symbol;
  final String price;
  final String percentage;
  final String amount;

  const CryptoDetailScreen({
    super.key,
    required this.imagePath,
    required this.name,
    required this.symbol,
    required this.price,
    required this.percentage,
    required this.amount,
  });

  Widget _buildActionButton(IconData icon, String label, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: const Color(0xff0050ff),
            size: 20,
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Extract crypto symbol from string like "0.000045 ETH" -> "ETH"
    final cryptoSymbol = symbol.split(' ').last;
    // Filter transactions based on the selected crypto
    final filteredTransactions = _transactions
        .where((t) => t.cryptoType.toLowerCase() == cryptoSymbol.toLowerCase())
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Color(0xff0050ff),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    "•",
                    style: TextStyle(
                      fontSize: 50,
                      color: Color(0xff0050ff),
                    ),
                  ),
                  Text(
                    " My $name Wallet",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      Icons.more_vert,
                      color: Color(0xff0050ff),
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
              Container(
                width: 120,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: const Color(0xff0050ff)),
                ),
                child: Row(
                  children: [
                    Image.asset(imagePath, width: 20, height: 20),
                    const SizedBox(width: 8),
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xff0050ff),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "US$price",
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    percentage,
                    style: TextStyle(
                      fontSize: 16,
                      color: percentage.contains('+') ? Colors.green : Colors.red,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "(US$amount)",
                    style: TextStyle(
                      fontSize: 16,
                      color: percentage.contains('+') ? Colors.green : Colors.red,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "last 24 hours",
                    style: TextStyle(
                      fontSize: 16,
                      color: percentage.contains('+') ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 16.0,
                  horizontal: 12.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildActionButton(Icons.send, 'Send', (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> SendScreenWallet(
                        cryptoSymbol: cryptoSymbol,
                        cryptoName: name,
                        cryptoLogo: imagePath,
                      )));
                    } ),
                    _buildActionButton(Icons.call_received, 'Receive', (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> ReceiveWalletScreen(
                        cryptoSymbol: cryptoSymbol,
                        cryptoName: name,
                        cryptoLogo: imagePath,
                      )));
                    } ),
                    _buildActionButton(Icons.wallet, 'Buy', (){} ),
                    _buildActionButton(Icons.swap_horiz, 'Swap', (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> SwapScreen(
                        cryptoSymbol: cryptoSymbol,
                        cryptoName: name,
                        cryptoLogo: imagePath,
                      )));
                    } ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Recent Transactions",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CryptoTransactionHistoryScreen(
                            cryptoSymbol: cryptoSymbol,
                            cryptoName: name,
                            cryptoLogo: imagePath,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      "See All",
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff0050ff),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: filteredTransactions.isEmpty
                    ? const Center(
                        child: Text(
                          "No transactions yet",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: filteredTransactions.length,
                        itemBuilder: (context, index) {
                          final transaction = filteredTransactions[index];

                          return ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => transaction.type == 'Received'
                                      ? ReceivedCryptoTransactionScreen(
                                          cryptoAmount: transaction.cryptoAmount,
                                          cryptoType: transaction.cryptoType,
                                          amountUsd: transaction.amount,
                                          imageUrl: transaction.imageUrl,
                                          date: transaction.date,
                                          status: TransactionStatus.confirmed,
                                        )
                                      : SentCryptoTransactionScreen(
                                          cryptoAmount: transaction.cryptoAmount,
                                          cryptoType: transaction.cryptoType,
                                          amountUsd: transaction.amount,
                                          imageUrl: transaction.imageUrl,
                                          date: transaction.date,
                                        ),
                                ),
                              );
                            },
                            leading: CircleAvatar(
                              backgroundColor: Colors.grey.shade100,
                              child: Image.asset(
                                transaction.imageUrl,
                                width: 30,
                                height: 30,
                              ),
                            ),
                            title: Text(
                              transaction.type,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              transaction.date,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "${transaction.type == 'Sent' ? '-' : '+'}US\$${transaction.amount}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: transaction.type == 'Received'
                                        ? Colors.green
                                        : Colors.black,
                                  ),
                                ),
                                Text(
                                  "${transaction.cryptoAmount} ${transaction.cryptoType}",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _Transaction {
  final String type;
  final String date;
  final double amount;
  final double cryptoAmount;
  final String cryptoType;
  final String imageUrl;

  _Transaction({
    required this.type,
    required this.date,
    required this.amount,
    required this.cryptoAmount,
    required this.cryptoType,
    required this.imageUrl,
  });
}

final List<_Transaction> _transactions = [
  _Transaction(
    type: 'Sent',
    date: '2024-06-01',
    amount: 150.0,
    cryptoAmount: 0.005,
    cryptoType: 'BTC',
    imageUrl: 'assets/images/bitcoin.png',
  ),
  _Transaction(
    type: 'Received',
    date: '2024-06-02',
    amount: 200.0,
    cryptoAmount: 0.01,
    cryptoType: 'ETH',
    imageUrl: 'assets/images/ether.png',
  ),
  _Transaction(
    type: 'Sent',
    date: '2024-06-02',
    amount: 200.0,
    cryptoAmount: 0.01,
    cryptoType: 'ETH',
    imageUrl: 'assets/images/ether.png',
  ),
  _Transaction(
    type: 'Received',
    date: '2024-06-03',
    amount: 100.0,
    cryptoAmount: 0.002,
    cryptoType: 'BTC',
    imageUrl: 'assets/images/bitcoin.png',
  ),
  _Transaction(
    type: 'Received',
    date: '2024-06-04',
    amount: 300.0,
    cryptoAmount: 0.015,
    cryptoType: 'MATIC',
    imageUrl: 'assets/images/polygon.png',
  ),
  _Transaction(
    type: 'Sent',
    date: '2024-06-05',
    amount: 50.0,
    cryptoAmount: 2.5,
    cryptoType: 'SOL',
    imageUrl: 'assets/images/solana.png',
  ),
  _Transaction(
    type: 'Received',
    date: '2024-06-06',
    amount: 100.0,
    cryptoAmount: 100.0,
    cryptoType: 'USDC',
    imageUrl: 'assets/images/usdc.png',
  ),
];