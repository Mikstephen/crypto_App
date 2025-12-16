



import 'package:flutter/material.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  String selectedFilter = 'All';
  
  // Sample transaction data
  final List<Transaction> transactions = [
    Transaction(
      type: 'buy',
      crypto: 'BTC',
      amount: 0.025,
      usdValue: 1250.00,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      status: 'completed',
    ),
    Transaction(
      type: 'send',
      crypto: 'ETH',
      amount: 0.5,
      usdValue: 875.50,
      date: DateTime.now().subtract(const Duration(days: 1)),
      status: 'completed',
      recipient: '0x742d...9f4a',
    ),
    Transaction(
      type: 'receive',
      crypto: 'BTC',
      amount: 0.01,
      usdValue: 500.00,
      date: DateTime.now().subtract(const Duration(days: 2)),
      status: 'completed',
      sender: '0x123a...8b2c',
    ),
    Transaction(
      type: 'sell',
      crypto: 'ETH',
      amount: 1.2,
      usdValue: 2100.00,
      date: DateTime.now().subtract(const Duration(days: 3)),
      status: 'completed',
    ),
    Transaction(
      type: 'buy',
      crypto: 'SOL',
      amount: 10,
      usdValue: 950.00,
      date: DateTime.now().subtract(const Duration(days: 5)),
      status: 'pending',
    ),
  ];

  List<Transaction> get filteredTransactions {
    if (selectedFilter == 'All') return transactions;
    return transactions.where((t) => t.type == selectedFilter.toLowerCase()).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Stack(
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
                    'Transaction History',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Filter chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: ['All', 'Buy', 'Sell', 'Send', 'Receive']
                      .map((filter) => Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: FilterChip(
                              label: Text(filter),
                              selected: selectedFilter == filter,
                              onSelected: (selected) {
                                setState(() {
                                  selectedFilter = filter;
                                });
                              },
                              backgroundColor: Colors.grey[100],
                              selectedColor: const Color(0xFF0500FF).withOpacity(0.1),
                              labelStyle: TextStyle(
                                color: selectedFilter == filter
                                    ? const Color(0xFF0500FF)
                                    : Colors.grey[700],
                                fontWeight: selectedFilter == filter
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                              side: BorderSide(
                                color: selectedFilter == filter
                                    ? const Color(0xFF0500FF)
                                    : Colors.transparent,
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Transaction list
            Expanded(
              child: filteredTransactions.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.receipt_long_outlined,
                            size: 64,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No transactions found',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: filteredTransactions.length,
                      itemBuilder: (context, index) {
                        final transaction = filteredTransactions[index];
                        return TransactionCard(transaction: transaction);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class TransactionCard extends StatelessWidget {
  final Transaction transaction;

  const TransactionCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _getTypeColor().withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getTypeIcon(),
              color: _getTypeColor(),
              size: 24,
            ),
          ),
          const SizedBox(width: 12),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _getTypeLabel(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      '${_isPositive() ? '+' : '-'}${transaction.amount} ${transaction.crypto}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _isPositive() ? Colors.green : Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatDate(),
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      '\$${transaction.usdValue.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                if (transaction.recipient != null || transaction.sender != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      transaction.recipient != null
                          ? 'To: ${transaction.recipient}'
                          : 'From: ${transaction.sender}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                  ),
                if (transaction.status == 'pending')
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Pending',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getTypeColor() {
    switch (transaction.type) {
      case 'buy':
        return const Color(0xFF0500FF);
      case 'sell':
        return Colors.orange;
      case 'send':
        return Colors.red;
      case 'receive':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  IconData _getTypeIcon() {
    switch (transaction.type) {
      case 'buy':
        return Icons.add_circle_outline;
      case 'sell':
        return Icons.remove_circle_outline;
      case 'send':
        return Icons.arrow_upward;
      case 'receive':
        return Icons.arrow_downward;
      default:
        return Icons.swap_horiz;
    }
  }

  String _getTypeLabel() {
    return '${transaction.type[0].toUpperCase()}${transaction.type.substring(1)} ${transaction.crypto}';
  }

  bool _isPositive() {
    return transaction.type == 'buy' || transaction.type == 'receive';
  }

  String _formatDate() {
    final now = DateTime.now();
    final difference = now.difference(transaction.date);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${transaction.date.day}/${transaction.date.month}/${transaction.date.year}';
    }
  }
}

class Transaction {
  final String type; // buy, sell, send, receive
  final String crypto;
  final double amount;
  final double usdValue;
  final DateTime date;
  final String status; // completed, pending, failed
  final String? recipient;
  final String? sender;

  Transaction({
    required this.type,
    required this.crypto,
    required this.amount,
    required this.usdValue,
    required this.date,
    required this.status,
    this.recipient,
    this.sender,
  });
}