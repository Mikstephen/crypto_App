import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class ConnectivityTest extends StatefulWidget {
  const ConnectivityTest({super.key});

  @override
  State<ConnectivityTest> createState() => _ConnectivityTestState();
}

class _ConnectivityTestState extends State<ConnectivityTest> {
  String _status = 'Checking...';
  
  @override
  void initState() {
    super.initState();
    _testConnectivity();
  }

  Future<void> _testConnectivity() async {
    try {
      // Test connectivity_plus
      final connectivityResult = await Connectivity().checkConnectivity();
      debugPrint('Connectivity result: $connectivityResult');
      
      // Test internet_connection_checker
      final hasInternet = await InternetConnectionChecker().hasConnection;
      debugPrint('Has internet: $hasInternet');
      
      setState(() {
        _status = 'Connectivity: $connectivityResult\nInternet: $hasInternet';
      });
    } catch (e) {
      debugPrint('Error testing connectivity: $e');
      setState(() {
        _status = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connectivity Test')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_status),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _testConnectivity,
              child: const Text('Test Again'),
            ),
          ],
        ),
      ),
    );
  }
}