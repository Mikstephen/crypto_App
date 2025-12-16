import 'package:flutter/material.dart';

class CryptoAssetItem extends StatelessWidget {
  final String imagePath;
  final String name;
  final String symbol;
  final String price;
  final String percentage;
  final String amount;
  final bool isLast;
  final VoidCallback? onTap;

  const CryptoAssetItem({
    super.key,
    required this.imagePath,
    required this.name,
    required this.symbol,
    required this.price,
    required this.percentage,
    required this.amount,
    this.isLast = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Row(
          children: [
            Image.asset(imagePath, width: 45, height: 45, fit: BoxFit.cover),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14
                  ),
                ),
                Text(symbol,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12
                  ),
                )
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(price,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 12
                  ),
                ),
                Row(
                  children: [
                    Text(percentage,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 10
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(amount,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 10
                      ),
                    ),
                  ],
                )
              ],
            )
          ],
        ),
        ),
       if (!isLast)  Divider(color: Colors.grey.shade50),
      ],
    );
  }
}