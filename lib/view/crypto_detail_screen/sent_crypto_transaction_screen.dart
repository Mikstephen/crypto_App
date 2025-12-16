import 'package:flutter/material.dart';

class SentCryptoTransactionScreen extends StatefulWidget {
  final double cryptoAmount;
  final String cryptoType;
  final double amountUsd;
  final String imageUrl;
  final String date;

  const SentCryptoTransactionScreen({
    super.key,
    required this.cryptoAmount,
    required this.cryptoType,
    required this.amountUsd,
    required this.imageUrl,
    required this.date,
  });

  @override
  State<SentCryptoTransactionScreen> createState() => _SentCryptoTransactionScreenState();
}

class _SentCryptoTransactionScreenState extends State<SentCryptoTransactionScreen> {
  // Use const for static strings
  static const String _status = 'Confirmed';
  static const String _toAddress = '0x4cbe58c50480...';
  static const String _feeEth = '0.00000096 ETH';
  static const String _feeUsd = 'US\$0.0029';

  // Helper widget for a single detail row
  Widget _buildDetailRow(
      {required String label, required Widget valueWidget, bool hasDivider = true, bool padBottom = true}) {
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
                    color: Colors.grey, // Lighter color for label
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
            color: Color(0xFFE0E0E0), // Use a very light grey divider
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Define the primary accent color once
    const Color primaryColor = Color(0xFF0500FF);
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor, // Default white for clean look
      body: SafeArea(
        child: Column(
          children: [
            // --- AppBar-like Header (Cleaner) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, size: 28, color: Colors.black54), // Subtle icon
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    'Transaction Details', // Descriptive Title
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.w600, // Semi-bold
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 44.0), // Spacer to balance the IconButton
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0), // Increase padding for more breathing room
                child: Column(
                  children: [
                    // --- SENT Icon and Amounts (Header Section) ---
                    Column(
                      children: [
                        // Icon (Cleaned up 'SENT' indicator)
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: primaryColor.withOpacity(0.1), // Light background for contrast
                          child: const Icon(Icons.arrow_upward, color: primaryColor, size: 24),
                        ),
                        const SizedBox(height: 12.0),
                        const Text(
                          'SENT',
                          style: TextStyle(fontSize: 16.0, color: Colors.black54, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 8.0),
                        // Primary Crypto Amount
                        Text(
                          '${widget.cryptoAmount} ${widget.cryptoType}',
                          style: const TextStyle(
                            fontSize: 34.0, // Larger, more prominent
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        // USD Equivalent (Subtle)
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
                        borderRadius: BorderRadius.circular(16.0), // Slightly less rounded corners
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1), // Very subtle shadow
                            spreadRadius: 0,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // --- Status ---
                          _buildDetailRow(
                            label: "Status",
                            valueWidget: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                              decoration: BoxDecoration(
                                color: Colors.green[50]!.withOpacity(0.6), // Lighter background
                                borderRadius: BorderRadius.circular(16.0),
                              ),
                              child: const Text(
                                _status,
                                style: TextStyle(
                                  fontSize: 15.0,
                                  color: Color(0xFF00C853), // Darker green text
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        const SizedBox(height: 20.0),

                        
                          // --- From ---
                          _buildDetailRow(
                            label: "From",
                            valueWidget: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  widget.imageUrl, // Crypto Icon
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

                          // --- To (Address) ---
                          _buildDetailRow(
                            label: "To Address",
                            valueWidget: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Use monospace font for technical details
                                const Text(
                                  _toAddress,
                                  style: TextStyle(
                                      fontSize: 15.0, fontWeight: FontWeight.w600, color: Colors.black87, fontFamily: 'monospace'),
                                ),
                                const SizedBox(width: 8.0),
                                // IconButton for better click area
                                InkWell(
                                  onTap: () { /* Copy to clipboard logic */ },
                                  child: const Icon(Icons.copy, size: 18, color: primaryColor),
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
                          const SizedBox(height: 20.0),

                          // --- Network Fee ---
                          _buildDetailRow(
                            label: "Network Fee",
                            valueWidget: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Text(
                                  _feeEth,
                                  style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600, color: Colors.black87),
                                ),
                                Text(
                                  _feeUsd,
                                  style: TextStyle(fontSize: 13.0, color: Colors.grey[500]),
                                ),
                              ],
                            ),
                          ),

                          
                    
                    // --- Bottom Link ---
                    TextButton.icon(
                      onPressed: () {
                        // Handle sharing the transaction
                      },
                      icon: const Icon(Icons.share, size: 18, color: primaryColor),
                      label: const Text(
                        'Share Transaction Details', // More explicit text
                        style: TextStyle(
                          fontSize: 15.0,
                          color: primaryColor,
                          fontWeight: FontWeight.w600
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
        )],
        ),
      ),
    );
  }
}