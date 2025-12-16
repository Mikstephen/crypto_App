import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crypto_app/providers/network_providers.dart';
import 'package:crypto_app/utils/network_helper.dart';
import 'package:crypto_app/widgets/network_status_widget.dart';

// Example 1: Basic usage with ConsumerWidget
class NetworkExampleScreen extends ConsumerWidget with NetworkHelper {
  const NetworkExampleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final networkStatus = ref.watch(isConnectedProvider);
    
    return Scaffold(
      body: Column(
        children: [
          const NetworkStatusWidget(),
          Expanded(
            child: networkStatus.when(
              data: (isConnected) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isConnected ? Icons.wifi : Icons.wifi_off,
                      size: 64,
                      color: isConnected ? Colors.green : Colors.red,
                    ),
                    Text(isConnected ? 'Connected' : 'Offline'),
                    ElevatedButton(
                      onPressed: () async {
                        if (await checkNetworkBeforeAction(ref, context)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Network action performed!')),
                          );
                        }
                      },
                      child: const Text('Test Network Action'),
                    ),
                  ],
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => const Text('Network Error'),
            ),
          ),
        ],
      ),
    );
  }
}

// Example 2: Manual network check
class ManualNetworkCheckExample extends ConsumerStatefulWidget {
  const ManualNetworkCheckExample({super.key});

  @override
  ConsumerState<ManualNetworkCheckExample> createState() => _ManualNetworkCheckExampleState();
}

class _ManualNetworkCheckExampleState extends ConsumerState<ManualNetworkCheckExample> {
  bool? _hasConnection;

  void _checkConnection() async {
    final hasConnection = await ref.read(networkCheckProvider.future);
    setState(() {
      _hasConnection = hasConnection;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manual Network Check')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_hasConnection != null)
              Text(_hasConnection! ? 'Connected' : 'No Connection'),
            ElevatedButton(
              onPressed: _checkConnection,
              child: const Text('Check Connection'),
            ),
          ],
        ),
      ),
    );
  }
}