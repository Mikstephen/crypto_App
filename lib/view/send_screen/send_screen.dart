import 'package:crypto_app/view/send_screen/send_screen_wallet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crypto_app/widgets/network_status_widget.dart';
import 'package:crypto_app/utils/network_helper.dart';

class SendScreen extends ConsumerStatefulWidget {
  const SendScreen({super.key});

  @override
  ConsumerState<SendScreen> createState() => _SendScreenState();
}

class _SendScreenState extends ConsumerState<SendScreen> with NetworkHelper {
  final TextEditingController searchController = TextEditingController();

  // Crypto data with name and logo URL
  final List<Map<String, String>> cryptoList = [
    {
      'title': 'BTC',
      'name': 'Bitcoin',
      'logo': 'assets/images/bitcoin.png',
    },
    {
      'title': 'ETH',
      'name': 'Ethereum',
      'logo': 'assets/images/ether.png',
    },
    {
      'title': 'ADA',
      'name': 'Cardano',
      'logo': 'assets/images/cardano.png',
    },
    {
      'title': 'USDC',
      'name': 'USD Coin',
      'logo': 'assets/images/usdc.png',
    },
    {
      'title': 'SOL',
      'name': 'Solana',
      'logo': 'assets/images/solana.png',
    },
    {
      'title': 'MATIC',
      'name': 'Polygon',
      'logo': 'assets/images/polygon.png',
    },
  ];

  List<Map<String, String>> _filteredItems = [];

  @override
  void initState() {
    super.initState();
    _filteredItems = cryptoList; // Initially show all cryptos
    searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    String query = searchController.text.toLowerCase();
    setState(() {
      _filteredItems = cryptoList
          .where((item) => item['name']!.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            const NetworkStatusWidget(),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                child: Column(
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
                    'Select Asset',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search by asset name',
                hintStyle: const TextStyle(fontSize: 12),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
            ),
              const SizedBox(height: 20),
              Expanded(
              child: _filteredItems.isEmpty
                  ? const Center(
                      child: Text('No results found'),
                    )
                  : ListView.builder(
                      itemCount: _filteredItems.length,
                      itemBuilder: (context, index) {
                        final crypto = _filteredItems[index];
                        return ListTile(
                        leading: Image.asset(
                          crypto['logo']!,
                          width: 30,
                          height: 40,
                        ),
                        title: Text(
                          crypto['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          crypto['name']!,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                        onTap: () async {
                          if (await checkNetworkBeforeAction(ref, context)) {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> SendScreenWallet(
                              cryptoSymbol: crypto['title']!,
                              cryptoName: crypto['name']!,
                              cryptoLogo: crypto['logo']!,
                           )));
                          }
                        },
                      );
                      },
                    ),
            ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
