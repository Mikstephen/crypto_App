import 'package:flutter/material.dart';

// 1. Define an Enum for possible transaction statuses
enum TransactionStatus {
  confirmed,
  pending,
  failed,
}

class ReceivedCryptoTransactionScreen extends StatefulWidget {
  final double cryptoAmount;
  final String cryptoType;
  final double amountUsd;
  final String imageUrl;
  final String date;
  // 1. ADD DYNAMIC STATUS FIELD
  final TransactionStatus status;

  const ReceivedCryptoTransactionScreen({
    super.key,
    required this.cryptoAmount,
    required this.cryptoType,
    required this.amountUsd,
    required this.imageUrl,
    required this.date,
    // Add required status
    required this.status,
  });

  @override
  State<ReceivedCryptoTransactionScreen> createState() => _ReceivedCryptoTransactionScreenState();
}

class _ReceivedCryptoTransactionScreenState extends State<ReceivedCryptoTransactionScreen> {
  // Static data for transaction details
  // 2. REMOVE STATIC _status
  static const String _fromAddress = '0x1a2b3c4d5e6f...';

  // Define base colors
  static const Color _confirmedColor = Color(0xFF00C853); // Green (for Confirmed)
  static const Color _pendingColor = Color(0xFFFF9800); // Orange (for Pending)
  static const Color _failedColor = Color(0xFFF44336); // Red (for Failed)

  // 3. Helper to get the correct accent color based on status
  Color get _accentColor {
    switch (widget.status) {
      case TransactionStatus.confirmed:
        return _confirmedColor;
      case TransactionStatus.pending:
        return _pendingColor;
      case TransactionStatus.failed:
        return _failedColor;
    }
  }

  // Helper widget for a single detail row (Reused from previous example)
  Widget _buildDetailRow(
      {required String label, required Widget valueWidget, bool hasDivider = true, bool padBottom = true}) {
    // ... (unchanged _buildDetailRow implementation)
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 16.0,
            bottom: padBottom ? 16.0 : 0.0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                    fontSize: 15.0,
                    color: Colors.grey,
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: valueWidget,
                ),
              ),
            ],
          ),
        ),
        if (hasDivider)
          const Divider(
            height: 1.0,
            color: Color(0xFFE0E0E0),
          ),
      ],
    );
  }

  // 4. Helper to get the capitalized status text
  String get _statusText {
    return widget.status.name[0].toUpperCase() + widget.status.name.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // --- AppBar-like Header ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, size: 28, color: Colors.black54),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    'Transaction Details',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 44.0),
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    // --- RECEIVED Icon and Amounts (Header Section) ---
                    Column(
                      children: [
                        // Icon (Color now depends on status/accent color)
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: _accentColor.withOpacity(0.1), // Dynamic background
                          child: Icon(Icons.arrow_downward, color: _accentColor, size: 24), // Dynamic icon color
                        ),
                        const SizedBox(height: 12.0),
                        const Text(
                          'RECEIVED',
                          style: TextStyle(fontSize: 16.0, color: Colors.black54, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 8.0),
                        // Primary Crypto Amount
                        Text(
                          '+${widget.cryptoAmount} ${widget.cryptoType}',
                          style: const TextStyle(
                            fontSize: 34.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        // USD Equivalent
                        Text(
                          'US\$${widget.amountUsd}',
                          style: theme.textTheme.titleMedium!.copyWith(
                            fontSize: 18.0,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30.0),
                    
                    // --- Transaction Details Card ---
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 0,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // --- Status (NOW DYNAMIC) ---
                          _buildDetailRow(
                            label: "Status",
                            valueWidget: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                              decoration: BoxDecoration(
                                // Use dynamic accent color
                                color: _accentColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              child: Text(
                                _statusText, // Use dynamic status text
                                style: TextStyle(
                                  fontSize: 15.0,
                                  color: _accentColor, // Use dynamic accent color
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        const SizedBox(height: 20.0),

                          
                          // --- To (My Wallet) ---
                          _buildDetailRow(
                            label: "To",
                            valueWidget: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  widget.imageUrl,
                                  width: 20,
                                  height: 20,
                                ),
                                const SizedBox(width: 8.0),
                                Text(
                                  'My ${widget.cryptoType} Wallet',
                                  style: const TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600, color: Colors.black87),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          // --- From (Address) ---
                          _buildDetailRow(
                            label: "From Address",
                            valueWidget: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Use monospace font for technical details
                                const Text(
                                  _fromAddress,
                                  style: TextStyle(
                                      fontSize: 15.0, fontWeight: FontWeight.w600, color: Colors.black87, fontFamily: 'monospace'),
                                ),
                                const SizedBox(width: 8.0),
                                InkWell(
                                  onTap: () { /* View address on explorer */ },
                                  child: Icon(Icons.open_in_new, size: 18, color: _accentColor), // Dynamic icon color
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20.0),

                          // --- Date ---
                          _buildDetailRow(
                            label: "Date",
                            valueWidget: Text(
                              widget.date,
                              style: const TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600, color: Colors.black87),
                            ),
                          ),

                    
                    // --- Bottom Link ---
                    TextButton.icon(
                      onPressed: () {
                        // Handle viewing transaction on block explorer
                      },
                      icon: Icon(Icons.language, size: 18, color: _accentColor), // Dynamic icon color
                      label: Text(
                        'View on Block Explorer',
                        style: TextStyle(
                          fontSize: 15.0,
                          color: _accentColor, // Dynamic text color
                          fontWeight: FontWeight.w600
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ]))),
          ],
        ),
      ),
    );
  }
}