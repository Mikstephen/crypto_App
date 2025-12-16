import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:crypto_app/services/network_services.dart';

// 1) A FutureProvider for on-demand checks (await it when you need a one-off)
final networkCheckProvider = FutureProvider.autoDispose<bool>((ref) async {
  return NetworkService().hasConnection();
});

// 2) A StreamProvider for real-time status (useful for UI that reacts immediately)
final networkStatusProvider = StreamProvider.autoDispose<InternetConnectionStatus>((ref) {
  // Keep listening while anyone watches
  return NetworkService().onStatusChange;
});

// 3) If you prefer a boolean stream provider
final isConnectedProvider = StreamProvider.autoDispose<bool>((ref) {
  return NetworkService().onConnectionChange;
});

