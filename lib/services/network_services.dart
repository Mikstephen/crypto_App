import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class NetworkService {
  NetworkService._private();
  static final NetworkService _instance = NetworkService._private();
  factory NetworkService() => _instance;

  // One-off check (returns true if device has real internet)
  Future<bool> hasConnection() async {
    final connResult = await Connectivity().checkConnectivity();
    if (connResult == ConnectivityResult.none) return false;
    return await InternetConnectionChecker().hasConnection;
  }

  // Stream that emits InternetConnectionStatus values
  Stream<InternetConnectionStatus> get onStatusChange =>
      InternetConnectionChecker().onStatusChange;

  // Optional: convenience stream of booleans
  Stream<bool> get onConnectionChange =>
      onStatusChange.map((status) => status == InternetConnectionStatus.connected);
}
