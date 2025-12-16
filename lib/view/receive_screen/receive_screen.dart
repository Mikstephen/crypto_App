import 'package:crypto_app/view/receive_screen/receive_wallet_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReceiveScreen extends StatefulWidget {
  const ReceiveScreen({super.key});

  @override
  State<ReceiveScreen> createState() => __ReceiveScreenState();
}

class __ReceiveScreenState extends State<ReceiveScreen> {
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
      backgroundColor: Colors.white,
      body: SafeArea(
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
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/fire.svg',
                    width: 15,
                    color: const Color(0xFF0500FF)
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    'Popular assets',
                    style: TextStyle(
                      color: Color(0xFF0500FF),
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 200,
                child: _filteredItems.isEmpty
                    ? const Center(
                        child: Text('No results found'),
                      )
                    : ListView.builder(
                        itemCount: _filteredItems.length > 3 ? 3 : _filteredItems.length,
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
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => ReceiveWalletScreen(
                                cryptoSymbol: crypto['title']!,
                                cryptoName: crypto['name']!,
                                cryptoLogo: crypto['logo']!,
                              )));
                            },
                          );
                        },
                      ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/fire.svg',
                    width: 15,
                    color: const Color(0xFF0500FF)
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    'All tokens',
                    style: TextStyle(
                      color: Color(0xFF0500FF),
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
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
                            onTap: () {
                             Navigator.push(context, MaterialPageRoute(builder: (context) => ReceiveWalletScreen(
                              cryptoSymbol: crypto['title']!,
                              cryptoName: crypto['name']!,
                              cryptoLogo: crypto['logo']!,
                             )));
                            },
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