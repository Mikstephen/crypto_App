import 'dart:async';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import '../view/no_internet_screen/no_internet_screen.dart';

class ConnectivityWrapper extends StatefulWidget {
  final Widget child;
  
  const ConnectivityWrapper({super.key, required this.child});

  @override
  State<ConnectivityWrapper> createState() => _ConnectivityWrapperState();
}

class _ConnectivityWrapperState extends State<ConnectivityWrapper> with WidgetsBindingObserver {
  bool _hasConnection = true;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  StreamSubscription<InternetConnectionStatus>? _internetSubscription;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initConnectivity();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Re-check connection when app comes to foreground
    if (state == AppLifecycleState.resumed) {
      _checkConnection();
    }
  }

  Future<void> _initConnectivity() async {
    // Check initial connection
    await _checkConnection();

    // Listen to connectivity changes (WiFi/Mobile/None)
    _connectivitySubscription = Connectivity()
        .onConnectivityChanged
        .listen(_onConnectivityChanged);

    // Listen to actual internet status changes (more reliable)
    _internetSubscription = InternetConnectionChecker()
        .onStatusChange
        .listen(_onInternetStatusChanged);
  }

  Future<void> _checkConnection() async {
    try {
      debugPrint('Checking connection...');
      final hasConnection = await InternetConnectionChecker().hasConnection;
      debugPrint('Connection result: $hasConnection');
      if (mounted) {
        setState(() => _hasConnection = hasConnection);
      }
    } catch (e) {
      debugPrint('Connection check error: $e');
      if (mounted) {
        setState(() => _hasConnection = false);
      }
    }
  }

  void _onConnectivityChanged(List<ConnectivityResult> results) {
    // Debounce to avoid excessive checks
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (results.contains(ConnectivityResult.none)) {
        if (mounted) {
          setState(() => _hasConnection = false);
        }
      } else {
        // Verify actual internet access
        _checkConnection();
      }
    });
  }

  void _onInternetStatusChanged(InternetConnectionStatus status) {
    // This provides more accurate real-time internet status
    debugPrint('Internet status changed: $status');
    if (mounted) {
      final isConnected = status == InternetConnectionStatus.connected;
      debugPrint('Setting connection status to: $isConnected');
      setState(() => _hasConnection = isConnected);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _connectivitySubscription?.cancel();
    _internetSubscription?.cancel();
    _debounceTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('ConnectivityWrapper: _hasConnection = $_hasConnection');
    return _hasConnection 
        ? widget.child 
        : NoInternetScreen(onRetry: _checkConnection);
  }
}