import 'package:flutter/material.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;

  // Sample watchlist data
  final List<Map<String, dynamic>> _watchlist = [
    {
      'name': 'Bitcoin',
      'symbol': 'BTC',
      'price': 43250.50,
      'change': 2.45,
      'image': 'assets/images/bitcoin.png',
      'color': const Color(0xFFF7931A),
    },
    {
      'name': 'Ethereum',
      'symbol': 'ETH',
      'price': 2280.30,
      'change': -1.23,
      'image': "assets/images/ether.png",
      'color': const Color(0xFF627EEA),
    },
    {
      'name': 'Polygon',
      'symbol': 'MATIC',
      'price': 0.6234,
      'change': 5.67,
      'image': "assets/images/polygon.png",
      'color': const Color(0xFF00AAE4),
    },
    {
      'name': 'Cardano',
      'symbol': 'ADA',
      'price': 0.4521,
      'change': -2.11,
      'image': "assets/images/cardano.png",
      'color': const Color(0xFF0033AD),
    },
    {
      'name': 'Solana',
      'symbol': 'SOL',
      'price': 98.45,
      'change': 8.92,
      'image': "assets/images/solana.png",
      'color': const Color(0xFF14F195),
    },
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..forward();

    _fade = CurvedAnimation(
      parent: _ctrl,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: Column(
            children: [
              _header(),
              _statsCard(),
              Expanded(
                child: _watchlist.isEmpty
                    ? _emptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: _watchlist.length,
                        itemBuilder: (context, index) {
                          return _cryptoCard(_watchlist[index], index);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _addButton(),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // HEADER
  // ─────────────────────────────────────────────────────────────
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 4),
                    blurRadius: 18,
                    color: Colors.black.withOpacity(.08),
                  ),
                ],
              ),
              child: Icon(Icons.arrow_back, size: 22, color: Colors.grey[700]),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              "Watchlist",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ),
          _iconButton(Icons.search),
        ],
      ),
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 18,
            color: Colors.black.withOpacity(.08),
          ),
        ],
      ),
      child: Icon(icon, size: 22, color: Colors.grey[700]),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // STATS CARD
  // ─────────────────────────────────────────────────────────────
  Widget _statsCard() {
    final totalValue = _watchlist.fold<double>(
        0, (sum, item) => sum + (item['price'] as double));
    final avgChange = _watchlist.isEmpty
        ? 0.0
        : _watchlist.fold<double>(
                0, (sum, item) => sum + (item['change'] as double)) /
            _watchlist.length;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF667EEA).withOpacity(.3),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem(
            "Total Assets",
            _watchlist.length.toString(),
            Icons.folder_outlined,
          ),
          Container(
            height: 50,
            width: 1,
            color: Colors.white.withOpacity(.3),
          ),
          _statItem(
            "Combined Value",
            "\$${totalValue.toStringAsFixed(2)}",
            Icons.attach_money,
          ),
          Container(
            height: 50,
            width: 1,
            color: Colors.white.withOpacity(.3),
          ),
          _statItem(
            "Avg Change",
            "${avgChange >= 0 ? '+' : ''}${avgChange.toStringAsFixed(2)}%",
            avgChange >= 0 ? Icons.trending_up : Icons.trending_down,
          ),
        ],
      ),
    );
  }

  Widget _statItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────
  // CRYPTO CARD
  // ─────────────────────────────────────────────────────────────
  Widget _cryptoCard(Map<String, dynamic> crypto, int index) {
    final isPositive = (crypto['change'] as double) >= 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // Navigate to crypto detail screen
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _cryptoIcon(crypto),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        crypto['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        crypto['symbol'],
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "\$${crypto['price'].toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isPositive
                            ? const Color(0xFF43E97B).withValues(alpha: 0.15)
                            : const Color(0xFFF5576C).withValues(alpha:0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                            size: 12,
                            color: isPositive
                                ? const Color(0xFF43E97B)
                                : const Color(0xFFF5576C),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            "${crypto['change'].abs().toStringAsFixed(2)}%",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isPositive
                                  ? const Color(0xFF43E97B)
                                  : const Color(0xFFF5576C),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.delete, color: Color(0xFFF5576C)),
                  onPressed: () => _removeFromWatchlist(index),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cryptoIcon(Map<String, dynamic> crypto) {
    final color = crypto['color'] as Color;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: crypto.containsKey('image')
          ? Image.asset(
              crypto['image'],
              width: 28,
              height: 28,
            )
          : Icon(crypto['icon'], size: 28, color: color),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // EMPTY STATE
  // ─────────────────────────────────────────────────────────────
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: const Color(0xFF0500FF).withValues(alpha:0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_outline,
              size: 80,
              color: Color(0xFF0500FF),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "No Cryptocurrencies Yet",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              "Start adding your favorite cryptocurrencies to track their performance",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // ADD BUTTON
  // ─────────────────────────────────────────────────────────────
  Widget _addButton() {
    return FloatingActionButton.extended(
      onPressed: _showAddDialog,
      backgroundColor: const Color(0xFF0500FF),
      elevation: 8,
      icon: const Icon(Icons.add, color: Colors.white),
      label: const Text(
        "Add Crypto",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // DIALOG & ACTIONS
  // ─────────────────────────────────────────────────────────────
  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text("Add to Watchlist"),
        content: const Text(
          "This feature would show a list of available cryptocurrencies to add to your watchlist.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Crypto added to watchlist!"),
                  backgroundColor: Color(0xFF0500FF),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text(
              "Add",
              style: TextStyle(color: Color(0xFF0500FF)),
            ),
          ),
        ],
      ),
    );
  }

  void _removeFromWatchlist(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text("Remove from Watchlist"),
        content: Text(
          "Are you sure you want to remove ${_watchlist[index]['name']} from your watchlist?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _watchlist.removeAt(index);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Removed from watchlist"),
                  backgroundColor: Color(0xFFF5576C),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text(
              "Remove",
              style: TextStyle(color: Color(0xFFF5576C)),
            ),
          ),
        ],
      ),
    );
  }
}